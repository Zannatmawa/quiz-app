const mysql = require("mysql2");

const db = mysql.createConnection({
    // host: "sql12.freesqldatabase.com",
    host: process.env.NEXT_PUBLIC_API_URL,
    user: "sql12823883",
    password: "gNZuyhfzvS",
    database: "sql12823883",
    // port: 3306
    port: process.env.PORT
});

db.connect((err) => {
    if (err) {
        console.error("Database connection failed:", err);
    } else {
        console.log("Connected to MySQL database ✅");

    }
});

module.exports = db;