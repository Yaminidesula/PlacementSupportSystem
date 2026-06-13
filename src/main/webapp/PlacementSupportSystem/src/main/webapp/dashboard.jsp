<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.university.placement.model.Student" %>
<%
    Student s = (Student) session.getAttribute("student");
    if (s == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard</title>
</head>
<body>
<h2>Welcome, <%= s.getName() %></h2>
<p>Email: <%= s.getEmail() %></p>
<p>Roll No: <%= s.getRollNo() %></p>
<p>Course: <%= s.getCourse() %></p>
<p>Branch: <%= s.getBranch() %></p>
<p>Verified: <%= s.isVerified() ? "Yes" : "No" %></p>

<form action="logout.jsp" method="post">
    <button type="submit">Logout</button>
</form>
</body>
</html>
