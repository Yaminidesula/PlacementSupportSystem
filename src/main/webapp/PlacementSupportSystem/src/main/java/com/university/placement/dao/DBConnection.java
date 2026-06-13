package com.university.placement.dao;

import java.sql.*;

public class DBConnection {
    private static final String URL = "jdbc:mysql://localhost:3306/placement_portal"; // your DB
    private static final String USER = "root"; // your DB user
    private static final String PASSWORD = "2005"; // your DB password

    public static Connection getConnection() throws SQLException, ClassNotFoundException {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
