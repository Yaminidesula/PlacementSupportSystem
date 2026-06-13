package com.university.placement.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.university.placement.dao.DBConnection;

@WebServlet("/UpdateApplicationStatusServlet")
public class UpdateApplicationStatusServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminEmail") == null) {
            response.sendRedirect("adminLogin.jsp?error=Please login as admin");
            return;
        }

        String idStr = request.getParameter("id");
        String status = request.getParameter("status");

        if (idStr == null || idStr.isEmpty() || status == null || status.isEmpty()) {
            response.sendRedirect("adminDashboard.jsp?error=Invalid request");
            return;
        }

        int applicationId = 0;
        try {
            applicationId = Integer.parseInt(idStr);
        } catch (NumberFormatException e) {
            response.sendRedirect("adminDashboard.jsp?error=Invalid application ID");
            return;
        }

        try (Connection con = DBConnection.getConnection()) {
            String updateQuery = "UPDATE student_applications SET status=? WHERE id=?";
            try (PreparedStatement ps = con.prepareStatement(updateQuery)) {
                ps.setString(1, status);
                ps.setInt(2, applicationId);

                int rowsUpdated = ps.executeUpdate();
                if (rowsUpdated > 0) {
                    response.sendRedirect("adminDashboard.jsp?success=Application status updated successfully");
                } else {
                    response.sendRedirect("adminDashboard.jsp?error=Application not found or already updated");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("adminDashboard.jsp?error=Database error occurred");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/plain");
        response.getWriter().write("OK: UpdateApplicationStatusServlet");
    }

}
