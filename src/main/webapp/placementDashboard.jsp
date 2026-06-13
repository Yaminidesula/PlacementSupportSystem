<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.university.placement.dao.DBConnection" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page session="false" %>
<%

    HttpSession session = request.getSession(false);
    if(session == null || session.getAttribute("adminEmail") == null) {
        response.sendRedirect("adminLogin.jsp?error=Please login as admin");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Placement Dashboard</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
<style>
body { font-family:'Poppins',sans-serif; background:#f4f7fc; margin:0; padding:0; color:#333; }
header { background: linear-gradient(90deg,#2e8b57,#4CAF50); color:white; padding:20px 40px; display:flex; justify-content:space-between; align-items:center; font-size:22px; font-weight:600; }
header a { color:white; text-decoration:none; padding:6px 12px; background:#e74c3c; border-radius:6px; transition:0.3s; }
header a:hover { background:#c0392b; }
.container { max-width:1200px; margin:30px auto; padding:0 20px; }
</style>
</head>
<body>
<header>
    Manage Placements
    <a href="adminDashboard.jsp">Back to Dashboard</a>
</header>
<div class="container">
<h2>Placements Page (Work in Progress)</h2>
<p>Add your placements table and features here.</p>
</div>
</body>
</html>
