<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.university.placement.dao.DBConnection" %>
<%@ page import="javax.servlet.http.*" %>

<%
    HttpSession sessionObj = request.getSession(false);
    if(sessionObj == null || sessionObj.getAttribute("userEmail") == null
       || !"student".equals(sessionObj.getAttribute("userRole"))) {
        response.sendRedirect("login.jsp?error=Please login");
        return;
    }
    String email = sessionObj.getAttribute("userEmail").toString();

    int placementId = 0;
    try {
        placementId = Integer.parseInt(request.getParameter("placementId"));
    } catch(Exception ex) {
        response.sendRedirect("studentPlacements.jsp?msg=Invalid placement ID");
        return;
    }

    try {
        Connection con = DBConnection.getConnection();

        // Fetch student details
        PreparedStatement psStudent = con.prepareStatement(
            "SELECT * FROM students WHERE email=?"
        );
        psStudent.setString(1, email);
        ResultSet rs = psStudent.executeQuery();
        if(rs.next()) {
            String name = rs.getString("name");
            String department = rs.getString("department");
            String education = rs.getString("education");
            String resume = rs.getString("resume");
            String photo = rs.getString("photo");

            // Check if already applied
            PreparedStatement psCheck = con.prepareStatement(
                "SELECT * FROM applied_placements WHERE student_email=? AND placement_id=?"
            );
            psCheck.setString(1, email);
            psCheck.setInt(2, placementId);
            ResultSet rsCheck = psCheck.executeQuery();

            if(!rsCheck.next()) {
                PreparedStatement psInsert = con.prepareStatement(
                    "INSERT INTO applied_placements(student_email, placement_id, name, department, education, resume, photo, status, applied_on) " +
                    "VALUES(?,?,?,?,?,?,?,?,NOW())"
                );
                psInsert.setString(1, email);
                psInsert.setInt(2, placementId);
                psInsert.setString(3, name);
                psInsert.setString(4, department);
                psInsert.setString(5, education);
                psInsert.setString(6, resume);
                psInsert.setString(7, photo);
                psInsert.setString(8, "Applied");
                psInsert.executeUpdate();
                psInsert.close();
            }

            rsCheck.close();
            psCheck.close();
        }

        rs.close();
        psStudent.close();
        con.close();

        response.sendRedirect("studentPlacements.jsp?msg=Applied successfully");

    } catch(Exception e){
        response.sendRedirect("studentPlacements.jsp?msg=Error: "+ e.getMessage());
    }
%>
