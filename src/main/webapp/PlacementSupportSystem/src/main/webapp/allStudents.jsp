<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.university.placement.dao.DBConnection" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page session="false" %>
<%
    // Check admin session
    HttpSession session = request.getSession(false);
    if(session == null || session.getAttribute("adminEmail") == null){
        response.sendRedirect("adminLogin.jsp?error=Please login as admin");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Registered Students</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
<style>
body{font-family:'Poppins',sans-serif;background:#f4f7fc;margin:0;color:#333;}
header{background:linear-gradient(90deg,#2e8b57,#4CAF50);color:#fff;padding:20px 40px;display:flex;justify-content:space-between;align-items:center;font-size:22px;font-weight:600;}
header a{color:white;text-decoration:none;padding:6px 12px;background:#e74c3c;border-radius:6px;}
header a:hover{background:#c0392b;}
.container{max-width:1200px;margin:30px auto;padding:0 20px;overflow-x:auto;}
h2{text-align:center;color:#2e8b57;margin-bottom:20px;font-size:28px;}
table{width:100%;border-collapse:collapse;background:#fff;border-radius:10px;overflow:hidden;box-shadow:0 10px 25px rgba(0,0,0,0.08);}
th, td{padding:12px 15px;text-align:left;border-bottom:1px solid #ddd;font-size:15px;}
th{background:linear-gradient(90deg,#2e8b57,#4CAF50);color:#fff;font-weight:600;}
tr:hover{background:#f0f2f5;}
button{padding:6px 12px;border:none;border-radius:5px;color:#fff;font-weight:600;cursor:pointer;margin-right:5px;}
.edit-btn{background:#3498db;}
.edit-btn:hover{background:#2980b9;}
.delete-btn{background:#e74c3c;}
.delete-btn:hover{background:#c0392b;}
.back-btn{display:inline-block;margin-bottom:15px;padding:10px 20px;background:linear-gradient(90deg,#2e8b57,#4CAF50);color:#fff;border-radius:6px;text-decoration:none;font-weight:600;transition:0.3s;}
.back-btn:hover{background:linear-gradient(90deg,#4CAF50,#2e8b57);transform:scale(1.05);}
@media(max-width:768px){th, td{font-size:14px;}}
</style>
</head>
<body>
<header>
    <span>All Registered Students</span>
    <a class="back-btn" href="adminDashboard.jsp">← Back to Dashboard</a>
</header>

<div class="container">
<h2>Verified Students List</h2>
<table>
<tr>
<th>ID</th><th>Name</th><th>Email</th><th>Roll No</th><th>Course</th><th>Branch</th><th>Phone</th><th>Actions</th>
</tr>
<%
    try {
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM students WHERE verified=1 ORDER BY id ASC");
        ResultSet rs = ps.executeQuery();
        while(rs.next()) {
            int id = rs.getInt("id");
%>
<tr>
<td><%= id %></td>
<td><%= rs.getString("name") %></td>
<td><%= rs.getString("email") %></td>
<td><%= rs.getString("roll_no") %></td>
<td><%= rs.getString("course") %></td>
<td><%= rs.getString("branch") %></td>
<td><%= rs.getString("phone") %></td>
<td>
<form action="${pageContext.request.contextPath}/EditStudentServlet" method="get" style="display:inline-block;">
<input type="hidden" name="id" value="<%= id %>">
<button class="edit-btn" type="submit">Edit</button>
</form>
<form action="${pageContext.request.contextPath}/DeleteStudentServlet" method="post" style="display:inline-block;">
<input type="hidden" name="id" value="<%= id %>">
<button class="delete-btn" type="submit">Remove</button>
</form>
</td>
</tr>
<%
        }
        rs.close(); ps.close(); con.close();
    } catch(Exception e){ e.printStackTrace(); }
%>
</table>
</div>
</body>
</html>
