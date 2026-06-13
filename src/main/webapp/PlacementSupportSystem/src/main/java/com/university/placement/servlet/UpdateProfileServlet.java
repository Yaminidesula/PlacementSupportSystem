package com.university.placement.servlet;

import java.io.File;
import java.io.IOException;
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

@WebServlet("/UpdateProfileServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1, // 1MB
    maxFileSize = 1024 * 1024 * 10,      // 10MB
    maxRequestSize = 1024 * 1024 * 20    // 20MB
)
public class UpdateProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // Path to save uploaded files
    private static final String UPLOAD_DIR = "uploads";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if(session == null || session.getAttribute("userEmail") == null 
           || !"student".equals(session.getAttribute("userRole"))) {
            response.sendRedirect("login.jsp?error=Please login");
            return;
        }

        String email = session.getAttribute("userEmail").toString();
        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String course = request.getParameter("course");
        String branch = request.getParameter("branch");

        // Directory to save uploaded files on server
        String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
        File uploadDir = new File(uploadPath);
        if(!uploadDir.exists()) uploadDir.mkdir();

        try {
            Connection con = DBConnection.getConnection();

            // Fetch existing file paths
            PreparedStatement psFetch = con.prepareStatement("SELECT photo, resume, qualification FROM students WHERE email=?");
            psFetch.setString(1, email);
            java.sql.ResultSet rs = psFetch.executeQuery();
            String oldPhoto = null, oldResume = null, oldQualification = null;
            if(rs.next()) {
                oldPhoto = rs.getString("photo");
                oldResume = rs.getString("resume");
                oldQualification = rs.getString("qualification");
            }
            rs.close(); psFetch.close();

            // Handle uploaded files
            Part photoPart = request.getPart("photo");
            Part resumePart = request.getPart("resume");
            Part qualificationPart = request.getPart("qualification");

            String photoPath = oldPhoto;
            String resumePath = oldResume;
            String qualificationPath = oldQualification;

            if(photoPart != null && photoPart.getSize() > 0) {
                String photoFile = System.currentTimeMillis() + "_" + photoPart.getSubmittedFileName();
                photoPart.write(uploadPath + File.separator + photoFile);
                photoPath = UPLOAD_DIR + "/" + photoFile;
            }

            if(resumePart != null && resumePart.getSize() > 0) {
                String resumeFile = System.currentTimeMillis() + "_" + resumePart.getSubmittedFileName();
                resumePart.write(uploadPath + File.separator + resumeFile);
                resumePath = UPLOAD_DIR + "/" + resumeFile;
            }

            if(qualificationPart != null && qualificationPart.getSize() > 0) {
                String qualFile = System.currentTimeMillis() + "_" + qualificationPart.getSubmittedFileName();
                qualificationPart.write(uploadPath + File.separator + qualFile);
                qualificationPath = UPLOAD_DIR + "/" + qualFile;
            }

            // Update student details in DB
            PreparedStatement psUpdate = con.prepareStatement(
                "UPDATE students SET name=?, phone=?, course=?, branch=?, photo=?, resume=?, qualification=? WHERE email=?"
            );
            psUpdate.setString(1, name);
            psUpdate.setString(2, phone);
            psUpdate.setString(3, course);
            psUpdate.setString(4, branch);
            psUpdate.setString(5, photoPath);
            psUpdate.setString(6, resumePath);
            psUpdate.setString(7, qualificationPath);
            psUpdate.setString(8, email);

            int updated = psUpdate.executeUpdate();
            psUpdate.close();
            con.close();

            if(updated > 0) {
                session.setAttribute("userName", name); // Update session name
                response.sendRedirect("studentProfile.jsp?success=Profile updated successfully");
            } else {
                response.sendRedirect("updateProfile.jsp?error=Failed to update profile");
            }

        } catch(Exception e) {
            e.printStackTrace();
            response.sendRedirect("updateProfile.jsp?error=" + e.getMessage());
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/plain");
        response.getWriter().write("OK: UpdateProfileServlet");
    }

}
