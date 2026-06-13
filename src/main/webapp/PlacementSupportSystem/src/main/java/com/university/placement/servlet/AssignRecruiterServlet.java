package com.university.placement.servlet;

import com.university.placement.dao.DBConnection;
import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class AssignRecruiterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int placementId = Integer.parseInt(request.getParameter("placement_id"));
        int recruiterId = Integer.parseInt(request.getParameter("recruiter_id"));

        try(Connection con = DBConnection.getConnection()){
            PreparedStatement ps = con.prepareStatement("UPDATE placements SET recruiter_id=? WHERE id=?");
            ps.setInt(1, recruiterId);
            ps.setInt(2, placementId);
            ps.executeUpdate();
            ps.close();
            request.getSession().setAttribute("assignMessage", "Recruiter assigned successfully!");
        } catch(Exception e){
            e.printStackTrace();
            request.getSession().setAttribute("assignMessage", "Error assigning recruiter!");
        }
        response.sendRedirect("adminDashboard.jsp#assign-recruiter");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/plain");
        response.getWriter().write("OK: AssignRecruiterServlet");
    }

}
