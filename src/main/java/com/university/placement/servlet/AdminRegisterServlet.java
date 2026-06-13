package com.university.placement.servlet;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.university.placement.dao.DBConnection;

@WebServlet("/AdminRegisterServlet")
public class AdminRegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");

        if(name==null || name.isEmpty() || email==null || email.isEmpty() ||
           password==null || password.isEmpty() || phone==null || phone.isEmpty()){
            response.sendRedirect("register.jsp?role=admin&error=Please+fill+all+required+fields");
            return;
        }

        try(Connection con = DBConnection.getConnection()){
            // Check if email exists
            PreparedStatement check = con.prepareStatement("SELECT id FROM admins WHERE email=?");
            check.setString(1, email);
            ResultSet rs = check.executeQuery();
            if(rs.next()){
                response.sendRedirect("register.jsp?role=admin&error=Email+already+exists");
                return;
            }

            // Insert admin
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO admins(name,email,password,phone) VALUES(?,?,?,?)");
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);
            ps.setString(4, phone);
            ps.executeUpdate();

            response.sendRedirect("adminLogin.jsp?message=Admin+registered+successfully");
        } catch(Exception e){
            e.printStackTrace();
            response.sendRedirect("register.jsp?role=admin&error="+e.getMessage());
        }
    }
}
