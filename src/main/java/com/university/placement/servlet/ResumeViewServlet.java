package com.university.placement.servlet;

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import com.university.placement.dao.DBConnection;

@WebServlet("/ResumeViewServlet")
public class ResumeViewServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        if (email == null || email.isEmpty()) {
            response.getWriter().write("No student selected");
            return;
        }

        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT resume, resume_name FROM students WHERE email=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Blob resumeBlob = rs.getBlob("resume");
                String resumeName = rs.getString("resume_name");

                if (resumeBlob != null && resumeName != null) {
                    response.setContentType("application/octet-stream");
                    response.setHeader("Content-Disposition", "attachment; filename=\"" + resumeName + "\"");

                    InputStream is = resumeBlob.getBinaryStream();
                    OutputStream os = response.getOutputStream();
                    byte[] buffer = new byte[4096];
                    int bytesRead;
                    while ((bytesRead = is.read(buffer)) != -1) {
                        os.write(buffer, 0, bytesRead);
                    }
                    os.flush();
                    os.close();
                    is.close();
                } else {
                    response.getWriter().write("Resume not uploaded yet.");
                }
            } else {
                response.getWriter().write("Student not found.");
            }

            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("Error fetching resume: " + e.getMessage());
        }
    }
}
