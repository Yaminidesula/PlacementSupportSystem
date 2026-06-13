<%@ page contentType="text/html;charset=UTF-8" language="java" session="true" %>
<%@ page import="javax.servlet.http.*" %>

<%
HttpSession sessionObj = request.getSession(false);
if(sessionObj == null || sessionObj.getAttribute("userEmail") == null
   || !"student".equals(sessionObj.getAttribute("userRole"))) {
    response.sendRedirect("login.jsp?error=Please login");
    return;
}
    String name = session.getAttribute("userName").toString();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Student Dashboard</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
<style>
body { font-family:'Poppins',sans-serif; background:linear-gradient(135deg,#0a192f,#112240); color:#e6f1ff; margin:0; padding:0; min-height:100vh; }
header { background: rgba(17,34,64,0.95); color:#e6f1ff; padding:20px 40px; display:flex; justify-content:space-between; align-items:center; font-size:20px; font-weight:600; border-bottom:2px solid #64ffda; }
header a { color:#0a192f; text-decoration:none; background:#64ffda; padding:10px 20px; border-radius:8px; font-weight:600; transition:0.3s ease; }
header a:hover { background:#52e0c4; transform:scale(1.05); }
.container { max-width:1000px; margin:70px auto; padding:20px; display:grid; grid-template-columns:repeat(auto-fit,minmax(260px,1fr)); gap:30px; }
.card { background: rgba(255,255,255,0.05); padding:40px 20px; border-radius:15px; text-align:center; transition:all 0.3s ease; cursor:pointer; box-shadow:0 8px 20px rgba(0,0,0,0.3); border-top:3px solid #64ffda; }
.card:hover { transform:translateY(-7px) scale(1.03); box-shadow:0 12px 25px rgba(0,0,0,0.4); }
.card i { font-size:50px; margin-bottom:18px; color:#64ffda; }
.card h3 { font-size:22px; margin-bottom:10px; color:#e6f1ff; font-weight:600; }
.card p { font-size:14px; color:#ccd6f6; }
a.card-link { text-decoration:none; color:inherit; display:block; }
@media(max-width:768px){ .container{ grid-template-columns:1fr; } header{ flex-direction:column; text-align:center; font-size:18px; } }
</style>
</head>
<body>

<header>
    <span><i class="fas fa-tachometer-alt"></i> Student Dashboard - <%= name %></span>
    <a href="logout.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a>
</header>

<div class="container">
    <!-- Profile Card -->
    <a href="<%= request.getContextPath() %>/studentProfile.jsp" class="card-link">
        <div class="card">
            <i class="fas fa-user-circle"></i>
            <h3>My Profile</h3>
            <p>View your personal and academic details</p>
        </div>
    </a>

    <!-- Placements Card -->
    <a href="<%= request.getContextPath() %>/studentPlacements.jsp" class="card-link">
        <div class="card">
            <i class="fas fa-briefcase"></i>
            <h3>Placements</h3>
            <p>Explore available placement opportunities</p>
        </div>
    </a>

    <!-- Applied Placements Card -->
    <a href="<%= request.getContextPath() %>/studentAppliedPlacements.jsp" class="card-link">
        <div class="card">
            <i class="fas fa-file-alt"></i>
            <h3>Applied Placements</h3>
            <p>View all placements you have applied for</p>
        </div>
    </a>
</div>

</body>
</html>
