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
<title>Available Placements</title>
<style>
body { font-family:'Poppins',sans-serif; background:#0a192f; color:#fff; margin:0; padding:20px; }
header { display:flex; justify-content:space-between; align-items:center; margin-bottom:30px; }
header h1 { color:#64ffda; font-size:22px; margin:0; }
header a { text-decoration:none; background:#64ffda; color:#0a192f; padding:8px 14px; border-radius:8px; font-weight:600; transition:0.3s; }
header a:hover { background:#52e0c4; }

h1 { text-align:center; color:#64ffda; margin-bottom:20px; }
.container { display:flex; flex-wrap:wrap; gap:20px; justify-content:center; }
.card { background: rgba(255,255,255,0.05); border-radius:12px; padding:20px; width:280px; cursor:pointer; transition: transform 0.3s, box-shadow 0.3s; }
.card:hover { transform:translateY(-5px) scale(1.02); box-shadow:0 15px 30px rgba(100,255,218,0.5); }
.applied-card { border: 2px solid #64ffda; }

.card h3 { margin:0 0 8px 0; font-size:18px; color:#64ffda; }
.card p { margin:4px 0; font-size:14px; }
.button-apply { padding:6px 12px; border:none; border-radius:6px; cursor:pointer; margin-top:10px; font-weight:600; }
.placement { background:#64ffda; color:#0a192f; }
.internship { background:#ffb347; color:#0a192f; }
.button-applied { background:#888; color:#fff; cursor:not-allowed; }
</style>
</head>
<body>

<header>
    <h1>Welcome, <%= studentName %></h1>
    <a href="StudentDashboard.jsp">Go to Dashboard</a>
</header>

<h1>Available Placements & Internships</h1>
<div class="container">
<%
try(Connection con = DBConnection.getConnection()) {
    PreparedStatement ps = con.prepareStatement("SELECT * FROM placements ORDER BY date DESC");
    ResultSet rs = ps.executeQuery();
    while(rs.next()){
        int placementId = rs.getInt("id");
        String company = rs.getString("company");
        String position = rs.getString("position");
        String location = rs.getString("location");
        String pkg = rs.getString("package");
        String type = rs.getString("type");
        String cardClass = "placement";
        if("Internship".equalsIgnoreCase(type)) cardClass="internship";

        // Check if already applied
        boolean applied=false;
        PreparedStatement psCheck = con.prepareStatement(
            "SELECT * FROM student_applications WHERE placement_id=? AND student_email=?");
        psCheck.setInt(1, placementId);
        psCheck.setString(2, studentEmail);
        ResultSet rsCheck = psCheck.executeQuery();
        if(rsCheck.next()) applied=true;
        rsCheck.close(); psCheck.close();
%>
<div class="card <%= applied ? "applied-card" : "" %>">
    <h3><%= company %></h3>
    <p><strong>Position:</strong> <%= position %></p>
    <p><strong>Location:</strong> <%= location %></p>
    <p><strong>Package:</strong> <%= pkg %></p>
    <p><strong>Type:</strong> <%= type %></p>
    <form action="${pageContext.request.contextPath}/ApplyPlacementServlet" method="post">
        <input type="hidden" name="placementId" value="<%= placementId %>">
        <% if(applied){ %>
            <button type="button" class="button-apply button-applied" disabled>Applied</button>
        <% } else { %>
            <button type="submit" class="button-apply <%= cardClass %>">Apply</button>
        <% } %>
    </form>
</div>
<%
    }
    rs.close(); ps.close();
} catch(Exception e){ e.printStackTrace(); %>
<p style="color:#ff6b6b;">Error loading placements</p>
<% } %>
</div>
</body>
</html>
