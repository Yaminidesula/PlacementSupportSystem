package com.university.placement.servlet;

import com.university.placement.model.Student;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class GenerateReportServlet {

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
        String sql = "INSERT INTO students (name, roll_no, email, password, course, branch, role, verified, college, phone) VALUES (?,?,?,?,?,?,?,?,?,?)";
        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement pst = conn.prepareStatement(sql)) {

            pst.setString(1, student.getName());
            pst.setString(2, student.getRollNo());
            pst.setString(3, student.getEmail());
            pst.setString(4, student.getPassword());
            pst.setString(5, student.getCourse());
            pst.setString(6, student.getBranch());
            pst.setString(7, student.getRole());
            pst.setBoolean(8, student.isVerified()); // auto-approved
            pst.setString(9, student.getCollege());
            pst.setString(10, student.getPhone());

            return pst.executeUpdate() > 0;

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
        String sql = "SELECT id FROM students WHERE email = ?";
        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement pst = conn.prepareStatement(sql)) {

            pst.setString(1, email);
            try (ResultSet rs = pst.executeQuery()) {
                return rs.next();
            }

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Login: find by email and password
    public Student findByEmailAndPassword(String email, String password) {
        String sql = "SELECT * FROM students WHERE email=? AND password=?";
        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement pst = conn.prepareStatement(sql)) {

            pst.setString(1, email);
            pst.setString(2, password);
            try (ResultSet rs = pst.executeQuery()) {
                if (rs.next()) {
                    Student student = new Student();
                    student.setId(rs.getInt("id"));
                    student.setName(rs.getString("name"));
                    student.setRollNo(rs.getString("roll_no"));
                    student.setEmail(rs.getString("email"));
                    student.setPassword(rs.getString("password"));
                    student.setCourse(rs.getString("course"));
                    student.setBranch(rs.getString("branch"));
                    student.setRole(rs.getString("role"));
                    student.setVerified(rs.getBoolean("verified"));
                    student.setCollege(rs.getString("college"));
                    student.setPhone(rs.getString("phone"));
                    return student;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null; // login failed
    }

    // Get all students
    public List<Student> findAll() {
        List<Student> students = new ArrayList<>();
        String sql = "SELECT * FROM students";
        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement pst = conn.prepareStatement(sql);
             ResultSet rs = pst.executeQuery()) {

            while (rs.next()) {
                Student s = new Student();
                s.setId(rs.getInt("id"));
                s.setName(rs.getString("name"));
                s.setRollNo(rs.getString("roll_no"));
                s.setEmail(rs.getString("email"));
                s.setPassword(rs.getString("password"));
                s.setCourse(rs.getString("course"));
                s.setBranch(rs.getString("branch"));
                s.setRole(rs.getString("role"));
                s.setVerified(rs.getBoolean("verified")); // students auto-approved
                s.setCollege(rs.getString("college"));
                s.setPhone(rs.getString("phone"));
                students.add(s);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return students;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/plain");
        response.getWriter().write("OK: GenerateReportServlet");
    }

}
