<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page session="false" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.university.placement.dao.DBConnection" %>


<%
    HttpSession session = request.getSession(false);
    if(session == null || session.getAttribute("userEmail") == null 
       || !"student".equals(session.getAttribute("userRole"))) {
        response.sendRedirect("login.jsp?error=Please login");
        return;
    }

    String email = session.getAttribute("userEmail").toString();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Update Profile</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
<style>
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #0a192f, #112240);
    color: #e6f1ff;
    margin: 0;
    padding: 20px;
}
h2 { color: #64ffda; text-align:center; margin-bottom: 20px; }
form.update-form {
    max-width: 700px;
    margin: 0 auto;
    background: rgba(255,255,255,0.05);
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.3);
}
form.update-form label {
    display: block;
    margin: 12px 0 6px 0;
    font-weight: 600;
    color: #64ffda;
}
form.update-form input[type="text"],
form.update-form input[type="email"],
form.update-form input[type="file"] {
    width: 100%;
    padding: 10px;
    border-radius: 8px;
    border: 1px solid #64ffda;
    background: rgba(255,255,255,0.1);
    color: #e6f1ff;
}
form.update-form button {
    margin-top: 20px;
    padding: 12px 25px;
    background: #64ffda;
    color: #0a192f;
    font-weight: 600;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    transition: 0.3s;
}
form.update-form button:hover {
    background: #52e0c4;
    transform: scale(1.05);
}
</style>
</head>
<body>

<h2>Update Profile</h2>

<%
    // Fetch current student info to pre-fill the form
    try {
        Connection con = com.university.placement.dao.DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM students WHERE email=?");
        ps.setString(1, email);
        ResultSet rs = ps.executeQuery();

        if(rs.next()) {
            String name = rs.getString("name");
            String phone = rs.getString("phone");
            String course = rs.getString("course");
            String branch = rs.getString("branch");
%>

<form class="update-form" action="${pageContext.request.contextPath}/UpdateProfileServlet" method="post" enctype="multipart/form-data">
    <label>Name</label>
    <input type="text" name="name" value="<%= name %>" required>

    <label>Phone</label>
    <input type="text" name="phone" value="<%= phone %>" required>

    <label>Course</label>
    <input type="text" name="course" value="<%= course %>" required>

    <label>Branch</label>
    <input type="text" name="branch" value="<%= branch %>" required>

    <label>Profile Photo (jpg/png)</label>
    <input type="file" name="photo">

    <label>Resume (PDF)</label>
    <input type="file" name="resume">

    <label>Educational Qualification (PDF)</label>
    <input type="file" name="qualification">

    <button type="submit">Update Profile</button>
</form>

<%
        } else {
            out.println("<p>No profile found.</p>");
        }
        rs.close();
        ps.close();
        con.close();
    } catch(Exception e) {
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        e.printStackTrace();
    }
%>

</body>
</html>
