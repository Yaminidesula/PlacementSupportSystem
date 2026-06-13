<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.university.placement.dao.DBConnection" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page session="false" %>

<%
HttpSession session = request.getSession(false);
if(session == null || session.getAttribute("userEmail") == null || !"student".equals(session.getAttribute("userRole"))) {
    response.sendRedirect("login.jsp?error=Please login first");
    return;
}
String studentEmail = session.getAttribute("userEmail").toString();
String studentName = "";
try(Connection con = DBConnection.getConnection()){
    PreparedStatement ps = con.prepareStatement("SELECT name FROM students WHERE email=?");
    ps.setString(1, studentEmail);
    ResultSet rs = ps.executeQuery();
    if(rs.next()){
        studentName = rs.getString("name");
    }
    rs.close(); ps.close();
} catch(Exception e){ e.printStackTrace(); }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Applied Placements</title>
<style>
body { font-family:'Poppins',sans-serif; background:#0a192f; color:#fff; margin:0; padding:20px; }
header { display:flex; justify-content:space-between; align-items:center; margin-bottom:30px; }
header h1 { color:#64ffda; font-size:22px; margin:0; }
header a { text-decoration:none; background:#64ffda; color:#0a192f; padding:8px 14px; border-radius:8px; font-weight:600; transition:0.3s; }
header a:hover { background:#52e0c4; }
h2 { text-align:center; color:#64ffda; margin-bottom:25px; }
.container { max-width:1000px; margin:auto; display:flex; flex-direction:column; gap:20px; }
.card { background: rgba(255,255,255,0.05); padding:20px; border-radius:12px; border:1px solid rgba(255,255,255,0.1); box-shadow:0 8px 30px rgba(0,0,0,0.4); transition: transform 0.3s, box-shadow 0.3s; cursor:pointer; }
.card:hover { transform: translateY(-5px) scale(1.02); box-shadow:0 15px 30px rgba(100,255,218,0.5); }
.card h3 { margin:0 0 8px 0; font-size:18px; color:#64ffda; }
.card p { margin:4px 0; font-size:14px; }
.status-badge { display:inline-block; padding:6px 14px; border-radius:20px; font-weight:600; margin-top:10px; font-size:14px; }
.status-approved { background: rgba(40,167,69,0.2); border:1px solid #28a745; color:#28a745; }
.status-rejected { background: rgba(220,53,69,0.2); border:1px solid #dc3545; color:#dc3545; }
.status-applied { background: rgba(255,193,7,0.2); border:1px solid #ffc107; color:#ffc107; }
.no-data { text-align:center; color:#ff6b6b; font-weight:600; margin-top:30px; }
</style>
</head>
<body>

<header>
    <h1>Welcome, <%= studentName %></h1>
    <a href="StudentDashboard.jsp">Go to Dashboard</a>
</header>

<h2>My Applied Placements</h2>
<div class="container">
<%
try(Connection con = DBConnection.getConnection()) {
    PreparedStatement ps = con.prepareStatement(
        "SELECT sa.status, p.company, p.position, p.location, p.type, p.package " +
        "FROM student_applications sa " +
        "JOIN placements p ON sa.placement_id = p.id " +
        "WHERE sa.student_email=? " +
        "ORDER BY sa.id DESC"
    );
    ps.setString(1, studentEmail);
    ResultSet rs = ps.executeQuery();
    boolean hasData=false;
    while(rs.next()){
        hasData=true;
        String company = rs.getString("company");
        String position = rs.getString("position");
        String location = rs.getString("location");
        String type = rs.getString("type");
        String pkg = rs.getString("package");
        String status = rs.getString("status");
        String statusClass = status.equalsIgnoreCase("Approved") ? "status-approved" :
                             status.equalsIgnoreCase("Rejected") ? "status-rejected" : "status-applied";
%>
<div class="card">
    <h3><%= company %> - <%= position %></h3>
    <p><strong>Type:</strong> <%= type %> | <strong>Location:</strong> <%= location %> | <strong>Package:</strong> <%= pkg %></p>
    <span class="status-badge <%= statusClass %>"><%= status %></span>
</div>
<%
    }
    if(!hasData){ %>
<p class="no-data">You haven’t applied to any placements yet.</p>
<% }
    rs.close(); ps.close();
} catch(Exception e){ e.printStackTrace(); %>
<p class="no-data">Error fetching applied placements.</p>
<% } %>
</div>
</body>
</html>
