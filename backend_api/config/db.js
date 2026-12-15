const fs = require("fs");
const { Sequelize } = require("sequelize");
require("dotenv").config();

const sslCa = process.env.MYSQL_SSL_CA?.trim();
const dialectOptions = {};

if (sslCa) {
  const caValue =
    sslCa.includes("-----BEGIN") || !fs.existsSync(sslCa)
      ? sslCa
      : fs.readFileSync(sslCa, "utf8");
  dialectOptions.ssl = {
    ca: caValue,
    rejectUnauthorized: true,
  };
}

const sequelize = new Sequelize(
  process.env.DB_NAME,
  process.env.DB_USER,
  process.env.DB_PASSWORD,
  {
    host: process.env.DB_HOST,
    port: Number(process.env.DB_PORT) || 3306,
    dialect: process.env.DB_DIALECT,
    logging: false,
    timezone: "+00:00",
    dialectOptions,
  },
);

sequelize
  .authenticate()
  .then(() => console.log("Database connected..."))
  .catch((err) => console.error("MYSQL ERROR:", err));

module.exports = sequelize;
