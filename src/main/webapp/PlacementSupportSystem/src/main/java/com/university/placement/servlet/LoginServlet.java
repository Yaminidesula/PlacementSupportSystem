package com.university.placement.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.university.placement.dao.DBConnection;
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement ps;
            if ("student".equals(role)) {
                ps = conn.prepareStatement("SELECT * FROM students WHERE email=? AND password=?");
            } else {
                ps = conn.prepareStatement("SELECT * FROM admins WHERE email=? AND password=?");
            }
            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                HttpSession session = request.getSession();
                session.setAttribute("userEmail", email);
                session.setAttribute("userName", rs.getString("name"));
                session.setAttribute("userRole", role);

                if ("student".equals(role)) {
                    response.sendRedirect("studentDashboard.jsp");
                } else {
                    response.sendRedirect("adminDashboard.jsp");
                }
            } else {
                response.sendRedirect("login.jsp?error=Invalid credentials!");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login.jsp?error=Login failed!");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/plain");
        response.getWriter().write("OK: LoginServlet");
    }

}
