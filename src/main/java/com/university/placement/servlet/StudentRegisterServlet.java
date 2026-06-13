package com.university.placement.servlet;

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;
import com.university.placement.dao.DBConnection;
import com.university.placement.util.EmailUtility;

@WebServlet("/StudentRegisterServlet")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2,
                 maxFileSize = 1024 * 1024 * 10,
                 maxRequestSize = 1024 * 1024 * 50)
public class StudentRegisterServlet extends HttpServlet {

    private static final String UPLOAD_DIR = "uploads";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html");

        String role = request.getParameter("role");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String rollNo = request.getParameter("roll_no");
        String course = request.getParameter("course");
        String branch = request.getParameter("branch");
        String skills = request.getParameter("skills");

        Part photoPart = request.getPart("photo");
        Part resumePart = request.getPart("resume");

        String photoFileName = "";
        String resumeFileName = "";

        String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();

        if (photoPart != null && photoPart.getSize() > 0)
            photoFileName = System.currentTimeMillis() + "_" + new File(photoPart.getSubmittedFileName()).getName();
        if (resumePart != null && resumePart.getSize() > 0)
            resumeFileName = System.currentTimeMillis() + "_" + new File(resumePart.getSubmittedFileName()).getName();

        try (Connection con = DBConnection.getConnection()) {

            PreparedStatement check = con.prepareStatement("SELECT id FROM students WHERE email=?");
            check.setString(1, email);
            ResultSet rs = check.executeQuery();
            if (rs.next()) {
                response.sendRedirect("register.jsp?role=student&error=Email already registered!");
                return;
            }

            String sql = "INSERT INTO students (name,email,password,phone,roll_no,course,branch,skills,photo,resume) VALUES (?,?,?,?,?,?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);
            ps.setString(4, phone);
            ps.setString(5, rollNo);
            ps.setString(6, course);
            ps.setString(7, branch);
            ps.setString(8, (skills != null ? skills : ""));
            ps.setString(9, photoFileName);
            ps.setString(10, resumeFileName);
            ps.executeUpdate();

            // Save uploaded files
            if (photoPart != null && photoPart.getSize() > 0)
                photoPart.write(uploadPath + File.separator + photoFileName);
            if (resumePart != null && resumePart.getSize() > 0)
                resumePart.write(uploadPath + File.separator + resumeFileName);

            // Send confirmation email
            boolean emailSent = EmailUtility.sendEmail(
                    email,
                    "Registration Successful - JNTUGV Placement Portal",
                    "Hello " + name + ",\n\nYour student account has been successfully registered.\n\nRegards,\nJNTUGV Placement Team"
            );

            if (emailSent) {
                response.sendRedirect("login.jsp?message=Registration successful! Check your email.");
            } else {
                response.sendRedirect("login.jsp?message=Registration successful, but email could not be sent. Check console logs.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("register.jsp?role=student&error=Error: " + e.getMessage());
        }
    }
}
