package com.university.placement.servlet;

import java.io.*;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.university.placement.dao.DBConnection;

@WebServlet("/PlacementDocViewServlet")
public class PlacementDocViewServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String placementId = request.getParameter("id");
        if(placementId == null || placementId.isEmpty()){
            response.getWriter().println("No placement selected.");
            return;
        }

        try(Connection con = DBConnection.getConnection()) {
            String sql = "SELECT placement_doc, company FROM placements WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(placementId));
            ResultSet rs = ps.executeQuery();

            if(rs.next()){
                Blob docBlob = rs.getBlob("placement_doc");
                String company = rs.getString("company");

                if(docBlob != null){
                    response.setContentType("application/pdf"); // assuming PDF
                    response.setHeader("Content-Disposition", "inline; filename=\"" + company + "_placement.pdf\"");
                    InputStream is = docBlob.getBinaryStream();
                    OutputStream os = response.getOutputStream();
                    byte[] buffer = new byte[4096];
                    int bytesRead;
                    while((bytesRead = is.read(buffer)) != -1){
                        os.write(buffer, 0, bytesRead);
                    }
                    is.close();
                    os.flush();
                    os.close();
                } else {
                    response.getWriter().println("No document uploaded for this placement.");
                }
            } else {
                response.getWriter().println("Placement not found.");
            }
            rs.close();
            ps.close();
        } catch(Exception e){
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
