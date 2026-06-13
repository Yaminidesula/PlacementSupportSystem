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

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userEmail") == null) {
            response.sendRedirect("student_login.jsp");
            return;
        }

        String studentEmail = (String) session.getAttribute("userEmail");
        Part filePart = request.getPart("resume");
        if (filePart == null || filePart.getSubmittedFileName().isEmpty()) {
            response.sendRedirect("student_profile.jsp?msg=No file selected");
            return;
        }

        String fileName = new File(filePart.getSubmittedFileName()).getName();
        InputStream is = filePart.getInputStream();

        try (Connection con = DBConnection.getConnection()) {
            // Update resume in DB
            String sql = "UPDATE students SET resume=?, resume_name=? WHERE email=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setBlob(1, is);
            ps.setString(2, fileName);
            ps.setString(3, studentEmail);
            ps.executeUpdate();
            ps.close();

            response.sendRedirect("student_profile.jsp?msg=Resume uploaded successfully");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("student_profile.jsp?msg=Error uploading resume: " + e.getMessage());
        }
    }
}
