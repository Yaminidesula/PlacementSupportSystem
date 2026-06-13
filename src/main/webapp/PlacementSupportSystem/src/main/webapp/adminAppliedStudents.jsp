<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.university.placement.dao.DBConnection" %>
<%@ page import="javax.servlet.http.*" %>

<%
    // Immediately check if admin session exists
    if (request.getSession(false) == null || request.getSession(false).getAttribute("adminEmail") == null) {
        response.sendRedirect("adminLogin.jsp?error=Please login as admin");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Applied Students</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
<style>
body { font-family:'Poppins',sans-serif; background:#0a192f; color:#e6f1ff; padding:30px; }
h2 { text-align:center; color:#64ffda; margin-bottom:20px; }
table { width:100%; border-collapse:collapse; }
th, td { padding:10px; border:1px solid #64ffda; text-align:left; vertical-align: middle; }
th { background:#64ffda; color:#0a192f; }
button { padding:5px 10px; margin:2px; cursor:pointer; border:none; border-radius:5px; }
.approve-btn { background: #28a745; color:#fff; }
.reject-btn { background: #dc3545; color:#fff; }
img { width:60px; height:60px; border-radius:50%; object-fit:cover; border:2px solid #64ffda; }
.resume-link { background:#64ffda; color:#0a192f; padding:5px 8px; border-radius:5px; text-decoration:none; font-weight:600; }
</style>
</head>
<body>

<h2>Applied Students</h2>

<table>
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Email</th>
    <th>Photo</th>
    <th>Resume</th>
    <th>Placement</th>
    <th>Status</th>
    <th>Actions</th>
</tr>

<%
try (Connection con = DBConnection.getConnection()) {

    String query = "SELECT sa.id, sa.student_email, sa.photo AS sa_photo, sa.resume AS sa_resume, sa.status, " +
                   "p.company, p.position, s.name, s.photo AS s_photo, s.resume AS s_resume " +
                   "FROM student_applications sa " +
                   "JOIN placements p ON sa.placement_id = p.id " +
                   "JOIN students s ON sa.student_email = s.email " +
                   "ORDER BY sa.applied_date DESC";

    PreparedStatement ps = con.prepareStatement(query);
    ResultSet rs = ps.executeQuery();

    while(rs.next()){
        int appId = rs.getInt("id");
        String studentName = rs.getString("name");
        String studentEmail = rs.getString("student_email");
        String saPhoto = rs.getString("sa_photo");
        String saResume = rs.getString("sa_resume");
        String sPhoto = rs.getString("s_photo");
        String sResume = rs.getString("s_resume");
        String status = rs.getString("status");
        String placement = rs.getString("company") + " - " + rs.getString("position");
%>

<tr>
    <td><%= appId %></td>
    <td><%= studentName %></td>
    <td><%= studentEmail %></td>
    <td>
        <% if(saPhoto != null && !saPhoto.isEmpty()){ %>
            <img src="<%= request.getContextPath() + "/uploads/" + saPhoto %>">
        <% } else if(sPhoto != null && !sPhoto.isEmpty()){ %>
            <img src="<%= request.getContextPath() + "/uploads/" + sPhoto %>">
        <% } else { %>
            <img src="<%= request.getContextPath() + "/uploads/default.png" %>">
        <% } %>
    </td>
    <td>
        <% if(saResume != null && !saResume.isEmpty()){ %>
            <a class="resume-link" href="<%= request.getContextPath() + "/uploads/" + saResume %>" target="_blank">View Resume</a>
        <% } else if(sResume != null && !sResume.isEmpty()){ %>
            <a class="resume-link" href="<%= request.getContextPath() + "/uploads/" + sResume %>" target="_blank">View Resume</a>
        <% } else { %>
            N/A
        <% } %>
    </td>
    <td><%= placement %></td>
    <td><%= status %></td>
    <td>
        <form action="${pageContext.request.contextPath}/UpdateApplicationStatusServlet" method="post" style="display:inline-block;">
            <input type="hidden" name="id" value="<%= appId %>">
            <button type="submit" name="status" value="Approved" class="approve-btn">Approve</button>
            <button type="submit" name="status" value="Rejected" class="reject-btn">Reject</button>
        </form>
    </td>
</tr>

<%
    }

    rs.close();
    ps.close();
} catch(Exception e){
    e.printStackTrace();
%>
<tr><td colspan="8" style="text-align:center; color:#ff6b6b;">Error fetching applied students.</td></tr>
<%
}
%>

</table>
</body>
</html>
 