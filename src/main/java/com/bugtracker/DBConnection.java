package com.bugtracker;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

public class DBConnection {
    private static final String URL = "jdbc:mysql://localhost:3306/signup";
    private static final String USER = "root";
    private static final String PASSWORD = "password"; // Change as needed

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    public static void initializeDatabase() throws SQLException {
        try (Connection conn = getConnection(); Statement stmt = conn.createStatement()) {
            // Create users table
            stmt.execute("CREATE TABLE IF NOT EXISTS users (" +
                "id INT AUTO_INCREMENT PRIMARY KEY, " +
                "email VARCHAR(100) UNIQUE NOT NULL, " +
                "password VARCHAR(100) NOT NULL, " +
                "role ENUM('admin','developer','user') DEFAULT 'user'" +
                ")");

            // Create bug_reports table
            stmt.execute("CREATE TABLE IF NOT EXISTS bug_reports (" +
                "id INT AUTO_INCREMENT PRIMARY KEY, " +
                "title VARCHAR(255) NOT NULL, " +
                "description TEXT, " +
                "status VARCHAR(50) DEFAULT 'Open', " +
                "email VARCHAR(100) NOT NULL, " +
                "reported_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, " +
                "FOREIGN KEY (email) REFERENCES users(email)" +
                ")");

            // Create assignments table
            stmt.execute("CREATE TABLE IF NOT EXISTS assignments (" +
                "id INT AUTO_INCREMENT PRIMARY KEY, " +
                "bug_id INT, " +
                "developer_email VARCHAR(100), " +
                "assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, " +
                "FOREIGN KEY (bug_id) REFERENCES bug_reports(id), " +
                "FOREIGN KEY (developer_email) REFERENCES users(email)" +
                ")");

            // Insert sample data
            stmt.execute("INSERT IGNORE INTO users (email, password, role) VALUES " +
                "('admin@example.com', 'admin123', 'admin'), " +
                "('dev@example.com', 'dev123', 'developer'), " +
                "('user@example.com', 'user123', 'user')");
        }
    }
}