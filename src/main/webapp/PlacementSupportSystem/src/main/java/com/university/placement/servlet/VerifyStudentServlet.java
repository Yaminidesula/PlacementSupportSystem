package com.university.placement.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.university.placement.dao.DBConnection;

@WebServlet("/VerifyStudentServlet")
public class VerifyStudentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");

        if(idParam == null || idParam.isEmpty()) {
            response.sendRedirect("unverifiedStudents.jsp?error=Invalid student ID");
            return;
        }

        try {
            int studentId = Integer.parseInt(idParam);

            // Get DB connection
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("UPDATE students SET verified=1 WHERE id=?");
            ps.setInt(1, studentId);

            int updated = ps.executeUpdate();
            ps.close();
            con.close();

            if(updated > 0) {
                response.sendRedirect("unverifiedStudents.jsp?message=Student verified successfully");
            } else {
                response.sendRedirect("unverifiedStudents.jsp?error=Failed to verify student");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("unverifiedStudents.jsp?error=Error: " + e.getMessage());
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/plain");
        response.getWriter().write("OK: VerifyStudentServlet");
    }

}
