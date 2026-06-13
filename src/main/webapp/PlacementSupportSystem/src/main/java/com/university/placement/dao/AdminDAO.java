package com.university.placement.dao;

import com.university.placement.model.Admin;
import java.sql.*;

public class AdminDAO {

    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/placement_portal_new";
    private static final String JDBC_USER = "root";
    private static final String JDBC_PASS = "2005";

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
    }

    // Save admin
    public boolean saveAdmin(Admin admin) {
        String sql = "INSERT INTO admins (name, email, password, college, phone) VALUES (?,?,?,?,?)";
        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement pst = conn.prepareStatement(sql)) {

            pst.setString(1, admin.getName());
            pst.setString(2, admin.getEmail());
            pst.setString(3, admin.getPassword());
            pst.setString(4, admin.getCollege());
            pst.setString(5, admin.getPhone());

            return pst.executeUpdate() > 0;

        } catch (SQLIntegrityConstraintViolationException e) {
            System.out.println("⚠️ Admin email already exists: " + admin.getEmail());
            return false;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Check if email exists
    public boolean emailExists(String email) {
        String sql = "SELECT id FROM admins WHERE email = ?";
        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement pst = conn.prepareStatement(sql)) {

            pst.setString(1, email);
            try (ResultSet rs = pst.executeQuery()) {
                return rs.next(); // true if email exists
            }

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Validate login by email and password
    public Admin validate(String email, String password) {
        String sql = "SELECT * FROM admins WHERE email = ? AND password = ?";
        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement pst = conn.prepareStatement(sql)) {

            pst.setString(1, email);
            pst.setString(2, password);
            try (ResultSet rs = pst.executeQuery()) {
                if (rs.next()) {
                    Admin admin = new Admin();
                    admin.setId(rs.getInt("id"));
                    admin.setName(rs.getString("name"));
                    admin.setEmail(rs.getString("email"));
                    admin.setPassword(rs.getString("password"));
                    admin.setCollege(rs.getString("college"));
                    admin.setPhone(rs.getString("phone"));
                    return admin;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
}
