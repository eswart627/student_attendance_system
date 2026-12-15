const fs = require("fs");
const { Sequelize } = require("sequelize");
require("dotenv").config();

const dialect = process.env.DB_DIALECT || "mysql";
const sslCa = (process.env.DB_SSL_CA || process.env.MYSQL_SSL_CA)?.trim();
const useSsl = process.env.DB_SSL?.trim().toLowerCase() === "true";
const dialectOptions = {};

if (sslCa) {
  const normalizedCa = sslCa.includes("\\n")
    ? sslCa.replace(/\\n/g, "\n")
    : sslCa;
  const caValue =
    normalizedCa.includes("-----BEGIN") || !fs.existsSync(normalizedCa)
      ? normalizedCa
      : fs.readFileSync(normalizedCa, "utf8");
  dialectOptions.ssl = {
    ca: caValue,
    rejectUnauthorized: true,
  };
} else if (useSsl) {
  dialectOptions.ssl = {
    require: true,
    rejectUnauthorized: false,
  };
}

const defaultPort = dialect === "postgres" ? 5432 : 3306;

const sequelize = new Sequelize(
  process.env.DB_NAME,
  process.env.DB_USER,
  process.env.DB_PASSWORD,
  {
    host: process.env.DB_HOST,
    port: Number(process.env.DB_PORT) || defaultPort,
    dialect,
    logging: false,
    timezone: "+00:00",
    dialectOptions,
  },
);

sequelize
  .authenticate()
  .then(() => console.log("Database connected..."))
  .catch((err) => console.error("DB ERROR:", err));

module.exports = sequelize;
