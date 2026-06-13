package com.university.placement.servlet;

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import com.university.placement.dao.DBConnection;

@WebServlet("/StudentRegisterServlet")
@MultipartConfig(fileSizeThreshold = 1024*1024*2, maxFileSize=1024*1024*10, maxRequestSize=1024*1024*50)
public class StudentRegisterServlet extends HttpServlet {

    private static final String UPLOAD_DIR = "uploads";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");

        // Student-specific fields
        String rollNo = request.getParameter("roll_no");
        String course = request.getParameter("course");
        String branch = request.getParameter("branch");
        String skills = request.getParameter("skills");

        Part photoPart = request.getPart("photo");
        Part resumePart = request.getPart("resume");
        String photoFileName = null;
        String resumeFileName = null;

        // Upload files if provided
        String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();

        if (photoPart != null && photoPart.getSize() > 0) {
            photoFileName = System.currentTimeMillis() + "_" + new File(photoPart.getSubmittedFileName()).getName();
            photoPart.write(uploadPath + File.separator + photoFileName);
        }

        if (resumePart != null && resumePart.getSize() > 0) {
            resumeFileName = System.currentTimeMillis() + "_" + new File(resumePart.getSubmittedFileName()).getName();
            resumePart.write(uploadPath + File.separator + resumeFileName);
        }

        Connection con = null;
        try {
            con = DBConnection.getConnection();

            // Insert into students table (role removed)
            String sql = "INSERT INTO students (name, email, password, phone, roll_no, course, branch, skills, photo, resume) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);
            ps.setString(4, phone);
            ps.setString(5, rollNo);
            ps.setString(6, course);
            ps.setString(7, branch);
            ps.setString(8, skills);
            ps.setString(9, photoFileName);
            ps.setString(10, resumeFileName);
            ps.executeUpdate();

            // Get generated student ID
            ResultSet rs = ps.getGeneratedKeys();
            int studentId = -1;
            if (rs.next()) studentId = rs.getInt(1);

            // Insert into resumes table if resume uploaded
            if (resumeFileName != null && studentId != -1) {
                PreparedStatement ps2 = con.prepareStatement(
                        "INSERT INTO resumes (student_id, file_name) VALUES (?, ?)");
                ps2.setInt(1, studentId);
                ps2.setString(2, resumeFileName);
                ps2.executeUpdate();
            }

            // Redirect to login page after successful registration
            response.sendRedirect("login.jsp?message=Registration successful");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("Error: " + e.getMessage());
        } finally {
            try { if (con != null) con.close(); } catch (Exception ex) {}
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/plain");
        response.getWriter().write("OK: StudentRegisterServlet");
    }

}
