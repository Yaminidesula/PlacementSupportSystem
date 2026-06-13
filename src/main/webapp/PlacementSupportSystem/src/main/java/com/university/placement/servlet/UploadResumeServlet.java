package com.university.placement.servlet;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;
import com.university.placement.dao.DBConnection;

@WebServlet("/UploadResumeServlet")
@MultipartConfig
public class UploadResumeServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if(session == null || session.getAttribute("userEmail") == null || !"student".equals(session.getAttribute("userRole"))) {
            response.sendRedirect("login.jsp?error=Please login first");
            return;
        }

        String studentEmail = session.getAttribute("userEmail").toString();
        Part part = request.getPart("resume");

        if(part != null && part.getSize() > 0) {
            String fileName = Paths.get(part.getSubmittedFileName()).getFileName().toString();

            // Create uploads directory if it doesn't exist
            String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
            File uploadDir = new File(uploadPath);
            if(!uploadDir.exists()) uploadDir.mkdir();

            // Save file
            part.write(uploadPath + File.separator + fileName);

            // Update student resume in DB
            try(Connection con = DBConnection.getConnection()) {
                PreparedStatement ps = con.prepareStatement("UPDATE students SET resume=? WHERE email=?");
                ps.setString(1, fileName);
                ps.setString(2, studentEmail);
                ps.executeUpdate();
                ps.close();
            } catch(Exception e) {
                e.printStackTrace();
            }
        }

        response.sendRedirect("studentDashboard.jsp?msg=Resume uploaded successfully");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/plain");
        response.getWriter().write("OK: UploadResumeServlet");
    }

}
