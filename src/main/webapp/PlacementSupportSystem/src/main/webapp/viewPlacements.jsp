<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.university.placement.dao.DBConnection" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page session="false" %>

<%
    HttpSession session = request.getSession(false);
    if(session == null || session.getAttribute("userEmail") == null 
       || !"student".equals(session.getAttribute("userRole"))) {
        response.sendRedirect("login.jsp?error=Please login");
        return;
    }
    String name = session.getAttribute("userName").toString();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Placement Opportunities</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
<style>
body { font-family:'Poppins',sans-serif; margin:0; background:#f2f5f9; color:#333;}
header { background: linear-gradient(90deg,#2e8b57,#4CAF50); color:#fff; padding:20px 40px; display:flex; justify-content:space-between; align-items:center; font-size:22px; font-weight:600; box-shadow:0 4px 6px rgba(0,0,0,0.1);}
header a { color:white; text-decoration:none; padding:8px 16px; background:#e74c3c; border-radius:6px; font-weight:500; transition:0.3s; }
header a:hover { background:#c0392b; }

.section-title { text-align:center; color:#2e8b57; font-weight:700; font-size:28px; margin-top:30px; margin-bottom:20px;}
.container { max-width:1200px; margin:0 auto 40px auto; padding:0 20px; display:grid; grid-template-columns: repeat(auto-fit, minmax(300px,1fr)); gap:25px; }

.placement-card { background:#fff; padding:25px 20px; border-radius:15px; box-shadow:0 12px 25px rgba(0,0,0,0.08); transition:0.3s; position:relative; display:flex; flex-direction:column; }
.placement-card:hover { transform: translateY(-5px); box-shadow:0 20px 40px rgba(0,0,0,0.12); }
.placement-card h3 { margin:0 0 10px; color:#2e8b57; font-size:20px; }
.placement-card p { margin:5px 0; font-size:14px; color:#555; line-height:1.4; }
.placement-card strong { color:#2e8b57; }
.company-info { font-style:italic; color:#666; font-size:13px; margin-bottom:8px; }
.eligibility-info { background:#eaf5ea; padding:5px 10px; border-radius:8px; font-weight:500; color:#2e8b57; font-size:13px; margin-bottom:10px; display:inline-block; }
.apply-btn { padding:8px 18px; border:none; border-radius:6px; background:#2e8b57; color:white; font-weight:600; cursor:pointer; margin-top:10px; transition:0.3s;}
.apply-btn:hover { background:#4CAF50; }

.alert-success { text-align:center; padding:12px; background:#d4edda; color:#155724; border-radius:8px; margin:20px; font-weight:500; }
.alert-error { text-align:center; padding:12px; background:#f8d7da; color:#721c24; border-radius:8px; margin:20px; font-weight:500; }

@media(max-width:768px){
    header { flex-direction:column; gap:10px; text-align:center; }
}
</style>
</head>
<body>

<header>
    <span><i class="fas fa-briefcase"></i> Placement Opportunities</span>
    <a href="studentDashboard.jsp"><i class="fas fa-arrow-left"></i> Dashboard</a>
</header>

<%
    String successMsg = request.getParameter("success");
    String errorMsg = request.getParameter("error");
    if(successMsg != null) {
%>
    <div class="alert-success"><%= successMsg %></div>
<%
    } else if(errorMsg != null) {
%>
    <div class="alert-error"><%= errorMsg %></div>
<%
    }
%>

<h2 class="section-title">Available Companies</h2>

<div class="container">
<%
try {
    Connection con = DBConnection.getConnection();
    PreparedStatement ps = con.prepareStatement(
        "SELECT id, company, position, eligibility, package, location, tasks, type, date, company_info FROM placements ORDER BY date DESC"
    );
    ResultSet rs = ps.executeQuery();
    boolean found = false;
    while(rs.next()){ 
        found = true;
        String eligibility = rs.getString("eligibility").toLowerCase();
        boolean eligible = eligibility.contains("all") || eligibility.contains(session.getAttribute("userRole").toString().toLowerCase());
%>
    <div class="placement-card">
        <h3><%= rs.getString("company") %></h3>
        <p class="company-info"><%= rs.getString("company_info") != null ? rs.getString("company_info") : "Leading IT/Corporate company" %></p>
        <p class="eligibility-info"><strong>Eligibility:</strong> <%= rs.getString("eligibility") %></p>
        <p><strong>Type:</strong> <%= rs.getString("type") %></p>
        <p><strong>Position:</strong> <%= rs.getString("position") %></p>
        <p><strong>Package/Stipend:</strong> <%= rs.getString("package") %></p>
        <p><strong>Location:</strong> <%= rs.getString("location") %></p>
        <p><strong>Tasks:</strong> <%= rs.getString("tasks") %></p>
        <p><strong>Date:</strong> <%= rs.getDate("date") %></p>
        <% if(eligible){ %>
        <form action="${pageContext.request.contextPath}/ApplyPlacementServlet" method="post">
            <input type="hidden" name="placementId" value="<%= rs.getInt("id") %>">
            <button type="submit" class="apply-btn">Apply</button>
        </form>
        <% } else { %>
            <p style="color:red; font-weight:500; margin-top:10px;">You are not eligible for this placement</p>
        <% } %>
    </div>
<%
    }
    if(!found){
%>
    <p style="grid-column:1/-1; text-align:center; color:#666;">No placement opportunities available currently.</p>
<%
    }
    rs.close(); ps.close(); con.close();
} catch(Exception e){ e.printStackTrace(); }
%>
</div>

</body>
</html>
