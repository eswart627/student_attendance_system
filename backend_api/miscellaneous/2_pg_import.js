const runImport = require("./0_import_dumps");

runImport("postgres").catch((err) => {
  console.error("Postgres import failed:", err.message || err);
  process.exit(1);
});
