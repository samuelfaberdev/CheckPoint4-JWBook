require("dotenv").config();
const mysql = require("mysql2");

const { DB_HOST, DB_PORT, DB_USER, DB_PASSWORD, DB_NAME } = process.env;

const connection = mysql.createConnection({
  host: DB_HOST,
  port: DB_PORT,
  user: DB_USER,
  password: DB_PASSWORD,
  database: DB_NAME,
});

connection.connect((err) => {
  if (err) {
    console.error(`error connecting to db: ${err.stack}`);
  } else {
    console.info("connected to db");
  }
});

module.exports = connection.promise();
