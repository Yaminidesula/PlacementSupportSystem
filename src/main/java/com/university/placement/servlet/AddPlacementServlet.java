package com.university.placement.servlet;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.university.placement.dao.DBConnection;

@WebServlet("/AddPlacementServlet")
@MultipartConfig(maxFileSize = 1024*1024*20) // max 20MB
public class AddPlacementServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String company = request.getParameter("company");
        String position = request.getParameter("position");
        String eligibility = request.getParameter("eligibility");
        String location = request.getParameter("location");
        String ctc = request.getParameter("package");
        String tasks = request.getParameter("tasks");
        String type = request.getParameter("type");
        String date = request.getParameter("date");
        String company_info = request.getParameter("company_info");
        String recruiter_id = request.getParameter("recruiter_id");

        Part docPart = request.getPart("placement_doc");
        InputStream docStream = null;
        if(docPart != null && docPart.getSize() > 0){
            docStream = docPart.getInputStream();
        }

        try(Connection con = DBConnection.getConnection()) {
            String sql = "INSERT INTO placements (company, position, eligibility, location, ctc, tasks, type, date, company_info, recruiter_id, placement_doc) " +
                         "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, company);
            ps.setString(2, position);
            ps.setString(3, eligibility);
            ps.setString(4, location);
            ps.setString(5, ctc);
            ps.setString(6, tasks);
            ps.setString(7, type);
            ps.setString(8, date);
            ps.setString(9, company_info);
            ps.setInt(10, Integer.parseInt(recruiter_id));
            if(docStream != null){
                ps.setBlob(11, docStream);
            } else {
                ps.setNull(11, java.sql.Types.BLOB);
            }
            ps.executeUpdate();
            ps.close();

            HttpSession session = request.getSession();
            session.setAttribute("placementMessage", "Placement added successfully!");
        } catch(Exception e){
            e.printStackTrace();
            HttpSession session = request.getSession();
            session.setAttribute("placementMessage", "Error adding placement: " + e.getMessage());
        }

        response.sendRedirect("adminDashboard.jsp#add-placement");
    }
}
