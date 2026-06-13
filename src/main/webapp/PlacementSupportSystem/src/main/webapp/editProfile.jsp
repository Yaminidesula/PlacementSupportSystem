<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.university.placement.dao.DBConnection" %>
<%@ page import="java.io.File" %>

<%
String idStr = request.getParameter("id");
if(idStr == null) {
    out.println("<p style='color:red;'>Invalid student ID!</p>");
    return;
}
int id = Integer.parseInt(idStr);
String name="", email="", rollNo="", course="", branch="", phone="", photo="";

try(Connection con = DBConnection.getConnection()){
    PreparedStatement ps = con.prepareStatement("SELECT * FROM students WHERE id=?");
    ps.setInt(1, id);
    ResultSet rs = ps.executeQuery();
    if(rs.next()){
        name = rs.getString("name");
        email = rs.getString("email");
        rollNo = rs.getString("roll_no");
        course = rs.getString("course");
        branch = rs.getString("branch");
        phone = rs.getString("phone");
        photo = rs.getString("photo");
    } else {
        out.println("<p style='color:red;'>Student not found!</p>");
        return;
    }
    rs.close();
    ps.close();
} catch(Exception e){
    e.printStackTrace();
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Edit Student Profile</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
<style>
body { font-family: 'Poppins', sans-serif; background:#0a192f; color:#e6f1ff; padding:30px; }
.container { max-width:600px; margin:auto; background: rgba(255,255,255,0.05); padding:25px; border-radius:16px; border:1px solid rgba(255,255,255,0.1); box-shadow:0 8px 30px rgba(0,0,0,0.4); }
h2 { text-align:center; color:#64ffda; margin-bottom:20px; }
input, select { width:100%; padding:10px; margin-bottom:15px; border:none; border-radius:6px; background: rgba(255,255,255,0.1); color:#e6f1ff; }
input::placeholder { color: rgba(255,255,255,0.6); }
button { background:#28a745; color:#fff; padding:10px 20px; border:none; border-radius:6px; cursor:pointer; font-weight:600; transition:0.2s; }
button:hover { background:#218838; }
img.student-photo { width:80px; height:80px; border-radius:50%; border:2px solid #64ffda; object-fit:cover; margin-bottom:15px; }
</style>
</head>
<body>

<div class="container">
<h2>Edit Student Profile</h2>
<form action="${pageContext.request.contextPath}/UpdateStudentServlet" method="post" enctype="multipart/form-data">
    <input type="hidden" name="id" value="<%= id %>">

    <label>Name:</label>
    <input type="text" name="name" value="<%= name %>" required>

    <label>Email:</label>
    <input type="email" name="email" value="<%= email %>" required>

    <label>Roll No:</label>
    <input type="text" name="roll_no" value="<%= rollNo %>" required>

    <label>Course:</label>
    <input type="text" name="course" value="<%= course %>" required>

    <label>Branch:</label>
    <input type="text" name="branch" value="<%= branch %>" required>

    <label>Phone:</label>
    <input type="text" name="phone" value="<%= phone %>" required>

    <label>Photo:</label>
    <input type="file" name="photo">
    <% if(photo != null && !photo.isEmpty()){ %>
        <img src="uploads/<%= photo %>" class="student-photo">
    <% } %>

    <button type="submit">Update Profile</button>
</form>
</div>

</body>
</html>
