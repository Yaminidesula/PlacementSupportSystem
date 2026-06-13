<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.university.placement.dao.DBConnection" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page session="false" %>
<%
    // Check admin session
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
<title>Registered Students</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
<style>
body { font-family:'Poppins',sans-serif; background:#f4f7fc; margin:0; padding:0; color:#333; }
header { background: linear-gradient(90deg,#2e8b57,#4CAF50); color:white; padding:20px 40px; display:flex; justify-content:space-between; align-items:center; font-size:22px; font-weight:600; }
header a { color:white; text-decoration:none; padding:6px 12px; background:#e74c3c; border-radius:6px; transition:0.3s; }
header a:hover { background:#c0392b; }
.container { max-width:1200px; margin:30px auto; padding:0 20px; overflow-x:auto; }
h2 { color:#2e8b57; text-align:center; margin-bottom:20px; font-size:28px; }
table { width:100%; border-collapse:collapse; background:#fff; border-radius:10px; overflow:hidden; box-shadow:0 10px 25px rgba(0,0,0,0.08); }
th, td { padding:12px 15px; text-align:left; border-bottom:1px solid #ddd; font-size:15px; }
th { background: linear-gradient(90deg,#2e8b57,#4CAF50); color:#fff; font-weight:600; }
tr:hover { background:#f0f2f5; }
@media(max-width:768px){ header { flex-direction:column; text-align:center; } th, td{font-size:14px;} }
</style>
</head>
<body>
<header>
    <span>Registered Students</span>
    <a href="adminDashboard.jsp">Back to Dashboard</a>
</header>

<div class="container">
<h2>All Verified Students</h2>
<table>
<tr>
<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Roll No</th>
<th>Course</th>
<th>Branch</th>
<th>Phone</th>
</tr>
<%
    try {
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM students WHERE verified=1 ORDER BY id DESC");
        ResultSet rs = ps.executeQuery();
        while(rs.next()) {
%>
<tr>
<td><%= rs.getInt("id") %></td>
<td><%= rs.getString("name") %></td>
<td><%= rs.getString("email") %></td>
<td><%= rs.getString("roll_no") %></td>
<td><%= rs.getString("course") %></td>
<td><%= rs.getString("branch") %></td>
<td><%= rs.getString("phone") %></td>
</tr>
<%
        }
        rs.close();
        ps.close();
        con.close();
    } catch(Exception e){ e.printStackTrace(); }
%>
</table>
</div>
</body>
</html>
