<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.university.placement.dao.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
<title>Recruiter Login</title>
<style>
body { font-family: 'Poppins', sans-serif; background:#0a192f; color:#e6f1ff; display:flex; justify-content:center; align-items:center; height:100vh; }
form { background:rgba(255,255,255,0.05); padding:40px; border-radius:12px; box-shadow:0 5px 20px rgba(0,0,0,0.5); display:flex; flex-direction:column; gap:20px; width:300px; }
input { padding:10px; border-radius:8px; border:none; background:rgba(255,255,255,0.1); color:#e6f1ff; }
button { padding:10px; border:none; border-radius:8px; background:#1e90ff; color:#fff; font-weight:600; cursor:pointer; }
</style>
</head>
<body>
<form method="post" action="${pageContext.request.contextPath}/RecruiterLoginServlet">
<h2>Recruiter Login</h2>
<input type="email" name="email" placeholder="Email" required>
<input type="password" name="password" placeholder="Password" required>
<button type="submit">Login</button>
<% String error = request.getParameter("error"); if(error != null){ %>
<p style="color:#ff6b6b; font-weight:600;"><%=error%></p>
<% } %>
</form>
</body>
</html>
