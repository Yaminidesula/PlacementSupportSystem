package com.university.placement.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.university.placement.util.EmailUtility;

@WebServlet("/SendEmailTestServlet")
public class SendEmailTestServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        // 🧠 Replace this email with your own test recipient
        String to = "yaminidesula@gmail.com";
        String subject = "📬 Test Email from Placement System";
        String message = "Hello! This is a test email from your Placement Portal project.";

        try {
            EmailUtility.sendEmail(to, subject, message);
            response.getWriter().println("<h3 style='color:green;'>✅ Email sent successfully to " + to + "</h3>");
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red;'>❌ Failed to send email: " + e.getMessage() + "</h3>");
        }
    }
}
