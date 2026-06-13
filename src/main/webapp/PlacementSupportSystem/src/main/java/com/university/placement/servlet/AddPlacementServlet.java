package com.university.placement.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.university.placement.dao.DBConnection;

@WebServlet("/AddPlacementServlet")
public class AddPlacementServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String company = request.getParameter("company");
        String position = request.getParameter("position");
        String eligibility = request.getParameter("eligibility");
        String location = request.getParameter("location");
        String pkg = request.getParameter("package");
        String description = request.getParameter("description");

        HttpSession session = request.getSession();

        try {
            Connection conn = DBConnection.getConnection();
            String sql = "INSERT INTO placements (company, position, eligibility, location, package, description) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, company);
            pstmt.setString(2, position);
            pstmt.setString(3, eligibility);
            pstmt.setString(4, location);
            pstmt.setString(5, pkg);
            pstmt.setString(6, description);

            int rows = pstmt.executeUpdate();
            if(rows > 0){
                session.setAttribute("placementMessage", "Placement added successfully!");
            } else {
                session.setAttribute("placementMessage", "Failed to add placement. Try again.");
            }

            response.sendRedirect("admindashboard.jsp"); // or the page you want to redirect after insert

        } catch(Exception e) {
            e.printStackTrace();
            session.setAttribute("placementMessage", "Error: " + e.getMessage());
            response.sendRedirect("admindashboard.jsp");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/plain");
        response.getWriter().write("OK: AddPlacementServlet");
    }

}
