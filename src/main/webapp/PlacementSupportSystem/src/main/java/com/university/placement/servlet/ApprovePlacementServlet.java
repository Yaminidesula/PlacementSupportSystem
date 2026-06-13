package com.university.placement.servlet;

import com.university.placement.dao.DBConnection;
import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class ApprovePlacementServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int appId = Integer.parseInt(request.getParameter("application_id"));

        try(Connection con = DBConnection.getConnection()){
            PreparedStatement ps = con.prepareStatement("UPDATE student_applications SET status='Approved' WHERE id=?");
            ps.setInt(1, appId);
            ps.executeUpdate();
            ps.close();
        } catch(Exception e){ e.printStackTrace(); }

        response.sendRedirect("recruiterDashboard.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/plain");
        response.getWriter().write("OK: ApprovePlacementServlet");
    }

}
