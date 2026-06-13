package com.university.placement.servlet;

import com.university.placement.dao.DBConnection;
import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class AddRecruiterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String company = request.getParameter("company");

        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement ps = con.prepareStatement("INSERT INTO recruiters(name,email,password,company) VALUES(?,?,?,?)");
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);
            ps.setString(4, company);
            ps.executeUpdate();
            ps.close();

            request.getSession().setAttribute("recruiterMessage", "Recruiter added successfully!");
        } catch(Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("recruiterMessage", "Error adding recruiter!");
        }
        response.sendRedirect("adminDashboard.jsp#add-recruiter");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/plain");
        response.getWriter().write("OK: AddRecruiterServlet");
    }

}
