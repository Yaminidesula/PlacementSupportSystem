package com.university.placement.servlet;

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import com.university.placement.dao.DBConnection;

@WebServlet("/ResumeUploadServlet")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
                 maxFileSize = 1024 * 1024 * 10,      // 10MB
                 maxRequestSize = 1024 * 1024 * 50)   // 50MB
public class ResumeUploadServlet extends HttpServlet {

    private static final String UPLOAD_DIR = "uploads";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userEmail") == null) {
            response.sendRedirect("student_login.jsp");
            return;
        }

        String studentEmail = (String) session.getAttribute("userEmail");

        // Get the uploaded file
        Part filePart = request.getPart("resume");
        if (filePart == null || filePart.getSubmittedFileName().isEmpty()) {
            response.getWriter().write("No file uploaded");
            return;
        }

        String fileName = new File(filePart.getSubmittedFileName()).getName();
        String uniqueFileName = System.currentTimeMillis() + "_" + fileName;

        // Define upload path
        String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();

        String filePath = uploadPath + File.separator + uniqueFileName;
        filePart.write(filePath);

        Connection con = null;
        try {
            con = DBConnection.getConnection();

            // Find student ID
            int studentId = -1;
            PreparedStatement ps1 = con.prepareStatement("SELECT id FROM students WHERE email=?");
            ps1.setString(1, studentEmail);
            ResultSet rs = ps1.executeQuery();
            if (rs.next()) {
                studentId = rs.getInt("id");
            }

            if (studentId != -1) {
                // Update student's resume column
                PreparedStatement ps2 = con.prepareStatement("UPDATE students SET resume=? WHERE id=?");
                ps2.setString(1, uniqueFileName);
                ps2.setInt(2, studentId);
                ps2.executeUpdate();

                // Insert into resumes table
                PreparedStatement ps3 = con.prepareStatement(
                    "INSERT INTO resumes (student_id, file_name) VALUES (?, ?)");
                ps3.setInt(1, studentId);
                ps3.setString(2, uniqueFileName);
                ps3.executeUpdate();

                response.sendRedirect("student_profile.jsp?msg=Resume uploaded successfully");
            } else {
                response.getWriter().write("Student not found for email: " + studentEmail);
            }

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
        response.getWriter().write("OK: ResumeUploadServlet");
    }

}
