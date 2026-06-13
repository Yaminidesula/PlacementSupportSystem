<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String message = request.getParameter("message");
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Student Login</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
<style>
body{margin:0;padding:0;font-family:'Poppins',sans-serif; background:linear-gradient(135deg,#0a192f,#112240,#0a192f); color:#e6f1ff; display:flex; justify-content:center; align-items:center; height:100vh;}
.container{background:rgba(17,34,64,0.9); padding:40px 50px; border-radius:20px; width:400px; text-align:center; box-shadow:0 0 25px rgba(100,255,218,0.2);}
h2{color:#64ffda;margin-bottom:20px;}
input{width:100%;padding:12px;margin:10px 0;border:1px solid #64ffda;border-radius:8px;background:transparent;color:#fff;}
button{width:100%;padding:12px;background:#64ffda;color:#0a192f;border:none;border-radius:8px;font-weight:600;cursor:pointer;}
button:hover{background:#52e0c4;transform:scale(1.03);}
a{color:#64ffda;text-decoration:none;}
.message{background:#4dff88;color:#0a192f;padding:10px;border-radius:8px;margin-bottom:10px;}
.error{background:#ff4d4d;color:#fff;padding:10px;border-radius:8px;margin-bottom:10px;}
</style>
</head>
<body>
<div class="container">
<h2>Student Login</h2>
<% if(message!=null){ %><div class="message"><%=message%></div><% } %>
<% if(error!=null){ %><div class="error"><%=error%></div><% } %>
<form action="${pageContext.request.contextPath}/<%=request.getContextPath()%>/StudentLoginServlet" method="post">
<input type="email" name="email" placeholder="Email" required>
<input type="password" name="password" placeholder="Password" required>
<button type="submit">Login</button>
</form>
<p>New student? <a href="register.jsp?role=student">Register here</a></p>
</div>
</body>
</html>
