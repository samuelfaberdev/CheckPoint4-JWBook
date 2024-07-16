require("dotenv").config();
const mysql = require("mysql2");

const { DB_HOST, DB_PORT, DB_USER, DB_PASSWORD, DB_NAME } = process.env;

const pool = mysql.createPool({
  host: DB_HOST,
  port: DB_PORT,
  user: DB_USER,
  password: DB_PASSWORD,
  database: DB_NAME,
  keepAliveInitialDelay: 10000, // 0 by default.
  enableKeepAlive: true, // false by default.
});

pool.getConnection((err) => {
  if (err) {
    console.error(`Error connecting to db: ${err.stack}`);
  } else {
    console.info("Connected to db");
  }
});

module.exports = pool.promise();
