package com.university.placement.servlet;

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.*;
import com.university.placement.dao.DBConnection;

@MultipartConfig(maxFileSize = 1024 * 1024 * 5) // max 5MB
public class UploadPhotoServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userEmail") == null) {
            response.sendRedirect("login.jsp?error=Please login");
            return;
        }

        String email = session.getAttribute("userEmail").toString();
        Part filePart = request.getPart("photo");

        if (filePart != null && filePart.getSize() > 0) {
            String fileName = System.currentTimeMillis() + "_" + filePart.getSubmittedFileName();
            String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();

            String filePath = uploadPath + File.separator + fileName;
            filePart.write(filePath);

            try (Connection con = DBConnection.getConnection()) {
                String sql = "UPDATE students SET photo=? WHERE email=?";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, fileName); // save filename in DB
                ps.setString(2, email);
                ps.executeUpdate();
                ps.close();
            } catch (SQLException | ClassNotFoundException e) {
                e.printStackTrace();
            }
        }

        response.sendRedirect("EditProfile.jsp?success=Photo uploaded successfully");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/plain");
        response.getWriter().write("OK: UploadPhotoServlet");
    }

}
