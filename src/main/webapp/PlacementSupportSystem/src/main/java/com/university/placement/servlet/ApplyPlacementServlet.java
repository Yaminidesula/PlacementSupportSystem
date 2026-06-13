package com.university.placement.servlet;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.university.placement.dao.DBConnection;

@WebServlet("/ApplyPlacementServlet")
public class ApplyPlacementServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if(session == null || session.getAttribute("userEmail") == null || !"student".equals(session.getAttribute("userRole"))) {
            response.sendRedirect("login.jsp?error=Please login first");
            return;
        }

        String studentEmail = session.getAttribute("userEmail").toString();
        int placementId = Integer.parseInt(request.getParameter("placementId"));

        try(Connection con = DBConnection.getConnection()) {
            // Check if already applied
            PreparedStatement check = con.prepareStatement(
                "SELECT * FROM student_applications WHERE placement_id=? AND student_email=?"
            );
            check.setInt(1, placementId);
            check.setString(2, studentEmail);
            ResultSet rs = check.executeQuery();
            if(!rs.next()) {
                PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO student_applications (student_email, placement_id, status) VALUES (?, ?, ?)"
                );
                ps.setString(1, studentEmail);
                ps.setInt(2, placementId);
                ps.setString(3, "Applied");
                ps.executeUpdate();
                ps.close();
            }
            rs.close(); check.close();
        } catch(Exception e) {
            e.printStackTrace();
        }

        // Redirect back with success message
        response.sendRedirect("studentPlacements.jsp?success=1");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/plain");
        response.getWriter().write("OK: ApplyPlacementServlet");
    }

}
