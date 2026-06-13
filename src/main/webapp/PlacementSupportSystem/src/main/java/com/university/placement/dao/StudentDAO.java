package com.university.placement.dao;

import com.university.placement.model.Student;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {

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

    // Save student
    public boolean saveStudent(Student student) {
        String query = "INSERT INTO students "
                + "(name, roll_no, email, password, course, branch, role, verified, college, phone) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setString(1, student.getName());
            stmt.setString(2, student.getRollNo());
            stmt.setString(3, student.getEmail());
            stmt.setString(4, student.getPassword());
            stmt.setString(5, student.getCourse());
            stmt.setString(6, student.getBranch());
            stmt.setString(7, student.getRole());
            stmt.setBoolean(8, true); // ✅ always verified
            stmt.setString(9, student.getCollege());
            stmt.setString(10, student.getPhone());

            return stmt.executeUpdate() > 0;

        } catch (SQLIntegrityConstraintViolationException e) {
            System.out.println("⚠️ Email already exists: " + student.getEmail());
            return false;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Check if email exists
    public boolean emailExists(String email) {
        String query = "SELECT id FROM students WHERE email = ?";
        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setString(1, email);
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next();
            }

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Login student by email and password
    public Student findByEmailAndPassword(String email, String password) {
        String query = "SELECT * FROM students WHERE email = ? AND password = ?";
        Student student = null;
        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setString(1, email);
            stmt.setString(2, password);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    student = new Student();
                    student.setId(rs.getInt("id"));
                    student.setName(rs.getString("name"));
                    student.setRollNo(rs.getString("roll_no"));
                    student.setEmail(rs.getString("email"));
                    student.setCourse(rs.getString("course"));
                    student.setBranch(rs.getString("branch"));
                    student.setRole(rs.getString("role"));
                    student.setVerified(true); // always true
                    student.setCollege(rs.getString("college"));
                    student.setPhone(rs.getString("phone"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return student;
    }

    // Get all students
    public List<Student> findAll() {
        List<Student> students = new ArrayList<>();
        String query = "SELECT * FROM students";
        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement stmt = conn.prepareStatement(query);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                Student s = new Student();
                s.setId(rs.getInt("id"));
                s.setName(rs.getString("name"));
                s.setRollNo(rs.getString("roll_no"));
                s.setEmail(rs.getString("email"));
                s.setCourse(rs.getString("course"));
                s.setBranch(rs.getString("branch"));
                s.setRole(rs.getString("role"));
                s.setVerified(true); // always true
                s.setCollege(rs.getString("college"));
                s.setPhone(rs.getString("phone"));
                students.add(s);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return students;
    }
}
