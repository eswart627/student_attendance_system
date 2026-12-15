const runImport = require("./0_import_dumps");

runImport("mysql").catch((err) => {
  console.error("MySQL import failed:", err.message || err);
  process.exit(1);
});
