const fs = require("fs");
const path = require("path");
require("dotenv").config({ path: path.join(__dirname, "..", ".env") });

const DUMPS_DIR = path.join(__dirname, "dbdumps");
const ORDER_FILE = path.join(__dirname, "order");

/**
 * Parse column names from the CREATE TABLE block of a mysqldump file.
 */
function parseColumns(sqlText, tableName) {
  const createRegex = new RegExp(
    "CREATE TABLE `" + tableName + "` \\(([\\s\\S]*?)\\) ENGINE=",
  );
  const match = sqlText.match(createRegex);
  if (!match) {
    throw new Error(`Could not find CREATE TABLE for ${tableName}`);
  }
  const cols = [];
  for (const line of match[1].split(/\r?\n/)) {
    const trimmed = line.trim();
    if (trimmed.startsWith("`")) {
      const endTick = trimmed.indexOf("`", 1);
      if (endTick > 1) {
        cols.push(trimmed.slice(1, endTick));
      }
    }
  }
  return cols;
}

/**
 * Parse all INSERT INTO `table` VALUES (...), (...); rows from a mysqldump file.
 */
function parseInsertRows(sqlText, tableName) {
  const prefix = `INSERT INTO \`${tableName}\` VALUES `;
  const rows = [];

  for (const rawLine of sqlText.split(/\r?\n/)) {
    if (!rawLine.startsWith(prefix)) continue;
    let i = prefix.length;
    const len = rawLine.length;

    while (i < len) {
      while (i < len && (rawLine[i] === " " || rawLine[i] === ",")) i++;
      if (i >= len || rawLine[i] === ";") break;
      if (rawLine[i] !== "(") {
        throw new Error(`Unexpected char '${rawLine[i]}' at ${i} in ${tableName}`);
      }
      i++; // skip '('

      const row = [];
      while (i < len) {
        while (i < len && rawLine[i] === " ") i++;
        if (rawLine[i] === "'") {
          i++; // skip opening quote
          let val = "";
          while (i < len) {
            const ch = rawLine[i];
            if (ch === "\\") {
              i++;
              const next = rawLine[i];
              if (next === "n") val += "\n";
              else if (next === "r") val += "\r";
              else if (next === "t") val += "\t";
              else if (next === "0") val += "\0";
              else val += next;
              i++;
            } else if (ch === "'") {
              if (rawLine[i + 1] === "'") {
                val += "'";
                i += 2;
              } else {
                i++; // skip closing quote
                break;
              }
            } else {
              val += ch;
              i++;
            }
          }
          row.push(val);
        } else {
          let token = "";
          while (i < len && rawLine[i] !== "," && rawLine[i] !== ")") {
            token += rawLine[i];
            i++;
          }
          token = token.trim();
          if (token === "NULL") row.push(null);
          else if (/^-?\d+(\.\d+)?$/.test(token)) row.push(Number(token));
          else row.push(token);
        }

        while (i < len && rawLine[i] === " ") i++;
        if (rawLine[i] === ",") {
          i++;
          continue;
        }
        if (rawLine[i] === ")") {
          i++;
          break;
        }
      }
      rows.push(row);
    }
  }
  return rows;
}

/**
 * Wait for models/index.js initial sequelize.sync() to create all required tables.
 */
async function waitForTables(sequelize, expectedTables) {
  const qi = sequelize.getQueryInterface();
  for (let attempt = 0; attempt < 40; attempt++) {
    const existing = (await qi.showAllTables()).map((t) =>
      typeof t === "string" ? t.toLowerCase() : String(t.tableName).toLowerCase(),
    );
    if (expectedTables.every((t) => existing.includes(t.toLowerCase()))) {
      return;
    }
    await new Promise((r) => setTimeout(r, 250));
  }
  throw new Error("Timed out waiting for Sequelize models to finish syncing.");
}

/**
 * Import all dbdumps/*.sql tables into the configured Sequelize database.
 * @param {"postgres" | "mysql"} [expectedDialect] Optional dialect guard.
 */
async function runImport(expectedDialect) {
  if (expectedDialect) {
    process.env.DB_DIALECT = process.env.DB_DIALECT || expectedDialect;
    if (process.env.DB_DIALECT !== expectedDialect) {
      throw new Error(
        `Expected DB_DIALECT=${expectedDialect} in .env, got '${process.env.DB_DIALECT}'`,
      );
    }
  }

  const { sequelize } = require("../models");
  try {
    const orderLines = fs
      .readFileSync(ORDER_FILE, "utf8")
      .split(/\r?\n/)
      .map((l) => l.trim())
      .filter(Boolean)
      .map((l) => l.replace(/^\d+\.\s*/, "").replace(/\.sql$/i, ""));

    await sequelize.authenticate();
    await waitForTables(sequelize, orderLines);

    const isPostgres = sequelize.getDialect() === "postgres";
    const quoteId = (id) => (isPostgres ? `"${id}"` : `\`${id}\``);
    const BATCH_SIZE = 500;

    for (const table of orderLines) {
      const dumpPath = path.join(DUMPS_DIR, `attendance_service_db_${table}.sql`);
      const sqlText = fs.readFileSync(dumpPath, "utf8");
      const columns = parseColumns(sqlText, table);
      const rows = parseInsertRows(sqlText, table);

      if (rows.length === 0) {
        console.log(`${table}: 0 rows (skipped)`);
        continue;
      }

      const activeIdx = table === "sessions" ? columns.indexOf("active") : -1;
      if (isPostgres && activeIdx !== -1) {
        for (const row of rows) {
          if (row[activeIdx] === 0 || row[activeIdx] === 1) {
            row[activeIdx] = Boolean(row[activeIdx]);
          }
        }
      }

      const colSql = columns.map(quoteId).join(", ");
      const tableSql = quoteId(table);
      let inserted = 0;

      for (let offset = 0; offset < rows.length; offset += BATCH_SIZE) {
        const batch = rows.slice(offset, offset + BATCH_SIZE);
        const replacements = [];
        const tuplesSql = batch
          .map((row) => {
            const placeholders = row.map((val) => {
              replacements.push(val);
              return "?";
            });
            return `(${placeholders.join(", ")})`;
          })
          .join(", ");

        const sql = isPostgres
          ? `INSERT INTO ${tableSql} (${colSql}) VALUES ${tuplesSql} ON CONFLICT DO NOTHING`
          : `INSERT IGNORE INTO ${tableSql} (${colSql}) VALUES ${tuplesSql}`;

        await sequelize.query(sql, { replacements });
        inserted += batch.length;
      }

      const [[countRow]] = await sequelize.query(
        `SELECT COUNT(*) AS cnt FROM ${tableSql}`,
      );
      console.log(
        `${table}: processed ${inserted} dump rows (table now has ${countRow.cnt} rows)`,
      );
    }

    console.log("Import completed successfully.");
  } finally {
    await sequelize.close().catch(() => {});
  }
}

if (require.main === module) {
  runImport().catch((err) => {
    console.error("Import failed:", err.message || err);
    process.exit(1);
  });
}

module.exports = runImport;
