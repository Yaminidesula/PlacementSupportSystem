<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.university.placement.model.Student" %>
<%@ page import="com.university.placement.dao.StudentDAO" %>

<%
    String admin = (String) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    StudentDAO dao = new StudentDAO();
    List<Student> students = dao.findAll();

    String message = (String) session.getAttribute("message");
    String error = (String) session.getAttribute("error");
    session.removeAttribute("message");
    session.removeAttribute("error");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Verify Students</title>
</head>
<body>
<h2>Verify / Unversity Students</h2>

<% if (message != null) { %>
    <p style="color:green;"><%= message %></p>
<% } %>
<% if (error != null) { %>
    <p style="color:red;"><%= error %></p>
<% } %>

<table border="1" cellpadding="5" cellspacing="0">
    <thead>
        <tr>
            <th>ID</th><th>Name</th><th>Roll No</th><th>Email</th>
            <th>Course</th><th>Branch</th><th>Status</th><th>Action</th>
        </tr>
    </thead>
    <tbody>
    <%
        for (Student s : students) {
    %>
        <tr>
            <td><%= s.getId() %></td>
            <td><%= s.getName() %></td>
            <td><%= s.getRollNo() %></td>
            <td><%= s.getEmail() %></td>
            <td><%= s.getCourse() %></td>
            <td><%= s.getBranch() %></td>
            <td><%= s.isVerified() ? "Verified" : "Pending" %></td>
            <td>
                <form action="verifyStudent" method="post" style="display:inline;">
                    <input type="hidden" name="id" value="<%= s.getId() %>">
                    <input type="hidden" name="action" value="<%= s.isVerified() ? "unverify" : "verify" %>">
                    <button type="submit"><%= s.isVerified() ? "Unverify" : "Verify" %></button>
                </form>
            </td>
        </tr>
    <%
        }
    %>
    </tbody>
</table>

<p><a href="adminDashboard.jsp">← Back to Dashboard</a></p>

</body>
</html>
