package com.squatterplatter.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConfig {
    // XAMPP default settings
    private static final String URL = "jdbc:mysql://localhost:3306/squatter_platter?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASSWORD = "";  
    private static final String DRIVER = "com.mysql.cj.jdbc.Driver";
    
    private static Connection connection = null;
    
    public static Connection getConnection() throws SQLException {
        try {
            Class.forName(DRIVER);
            
            if (connection == null || connection.isClosed()) {
                System.out.println("=== DB CONNECTION ===");
                System.out.println("URL: " + URL);
                System.out.println("User: " + USER);
                System.out.println("Password: [empty]");
                
                connection = DriverManager.getConnection(URL, USER, PASSWORD);
                System.out.println("✓ Database connected successfully!");
            }
        } catch (ClassNotFoundException e) {
            System.err.println("✗ JDBC Driver not found!");
            throw new SQLException("JDBC Driver not found", e);
        } catch (SQLException e) {
            System.err.println("✗ Connection failed: " + e.getMessage());
            throw e;
        }
        return connection;
    }
    
    public static void closeConnection() {
        try {
            if (connection != null && !connection.isClosed()) {
                connection.close();
                connection = null;
            }
        } catch (SQLException e) {
            System.err.println("Error closing connection: " + e.getMessage());
        }
    }
}