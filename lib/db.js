const mysql = require("mysql2");

const db = mysql.createConnection({
    host: "sql12.freesqldatabase.com",
    user: "sql12823883",
    password: "gNZuyhfzvS",
    database: "sql12823883",
    port: 3306
});

db.connect((err) => {
    if (err) {
        console.error("Database connection failed:", err);
    } else {
        console.log("Connected to MySQL database ✅");

    }
});

module.exports = db;