<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String role = request.getParameter("role") != null ? request.getParameter("role") : "student";
    String error = request.getParameter("error");
    String message = request.getParameter("message");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title><%= role.equals("admin") ? "Admin" : "Student" %> Registration</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
/* ================= GLOBAL STYLES ================= */
*{margin:0;padding:0;box-sizing:border-box;font-family:'Poppins',sans-serif;}
body{
    height:100vh; width:100%;
    background: linear-gradient(135deg,#0a192f,#112240,#0a192f);
    color:#e6f1ff; display:flex; flex-direction:column; overflow-x:hidden;
}
header{
    width:100%; text-align:center; font-weight:700; font-size:32px;
    padding:20px 0; color:#64ffda; background:rgba(10,25,47,0.95);
    box-shadow:0 5px 20px rgba(0,0,0,0.5); position:sticky; top:0; z-index:10;
}
main{
    flex:1; display:flex; justify-content:center; align-items:center; padding:50px 20px; position:relative;
}
main::before, main::after{
    content:''; position:absolute; border-radius:50%; filter:blur(120px); opacity:0.5;
}
main::before{width:350px;height:350px;background:#64ffda;top:10%;left:5%;}
main::after{width:400px;height:400px;background:#00bcd4;bottom:5%;right:10%;}
.form-wrapper{
    width:100%; max-width:1100px; background:rgba(17,34,64,0.9); border-radius:20px;
    padding:50px 70px; box-shadow:0 0 40px rgba(0,0,0,0.5); backdrop-filter: blur(10px);
    animation: fadeIn 1.2s ease;
}
@keyframes fadeIn{from{opacity:0;transform:translateY(30px);}to{opacity:1;transform:translateY(0);}}
h2{text-align:center;color:#64ffda;margin-bottom:25px;font-size:30px;letter-spacing:0.5px;}
.error{background:#ff4d4d;color:#fff;padding:10px;border-radius:8px;margin-bottom:15px;text-align:center;}
.message{background:#4dff88;color:#0a192f;padding:10px;border-radius:8px;margin-bottom:15px;text-align:center;}

/* ===== ROLE SWITCH ===== */
.role-switch{
    display:flex; justify-content:center; gap:20px; margin-bottom:30px;
}
.role-switch button{
    padding:12px 30px; border:none; border-radius:8px; font-weight:600; cursor:pointer; transition:0.3s; font-size:15px;
}
.role-switch .student{
    background:<%= "student".equals(role) ? "#52e0c4" : "transparent" %>;
    color:<%= "student".equals(role) ? "#0a192f" : "#64ffda" %>; border:1px solid #64ffda;
}
.role-switch .admin{
    background:<%= "admin".equals(role) ? "#ffb74d" : "transparent" %>;
    color:<%= "admin".equals(role) ? "#0a192f" : "#64ffda" %>; border:1px solid #ffb74d;
}
.role-switch button:hover{transform:scale(1.08); box-shadow:0 0 10px #64ffda;}

/* ===== FORM GRID ===== */
form{
    display:grid; grid-template-columns:1fr 1fr; gap:25px 40px;
}
@media(max-width:768px){form{grid-template-columns:1fr;}}
.section-title{grid-column:1 / -1;color:#64ffda;font-weight:600;font-size:18px;margin-top:15px;border-bottom:1px solid #64ffda;padding-bottom:5px;}
.form-group{
    display:flex; align-items:center; background:rgba(255,255,255,0.05); border:1px solid rgba(100,255,218,0.3);
    border-radius:8px; padding:12px 15px; transition:0.3s;
}
.form-group:hover{border-color:#64ffda; box-shadow:0 0 12px rgba(100,255,218,0.4); transform:translateY(-2px);}
.form-group i{color:#64ffda; font-size:16px; margin-right:10px;}
.form-group input, .form-group select{flex:1; border:none; outline:none; background:transparent; color:#e6f1ff; font-size:15px;}
form select option{color:#0a192f; background:#f9fbfd;}
button.submit-btn{
    grid-column:1 / -1; margin-top:20px; background:#64ffda; color:#0a192f; border:none; padding:15px; font-size:17px; border-radius:8px; cursor:pointer; font-weight:600; transition:0.3s;
}
button.submit-btn:hover{background:#52e0c4; transform:scale(1.05); box-shadow:0 0 15px #64ffda;}
p{text-align:center; grid-column:1 / -1; margin-top:10px;}
p a{text-decoration:none; color:#64ffda; font-weight:500;}
p a:hover{text-decoration:underline;}
</style>
<script>
function switchRole(role){
    window.location.href="register.jsp?role=" + role;
}
</script>
</head>
<body>
<header>JNTUGV Placement Portal</header>
<main>
<div class="form-wrapper">
    <h2><%= role.equals("admin") ? "Admin" : "Student" %> Registration</h2>

    <% if(error!=null){ %><div class="error"><%=error%></div><% } %>
    <% if(message!=null){ %><div class="message"><%=message%></div><% } %>

    <div class="role-switch">
        <button type="button" class="student" onclick="switchRole('student')">Student Register</button>
        <button type="button" class="admin" onclick="switchRole('admin')">Admin Register</button>
    </div>

    <!-- FORM SUBMIT -->
    <form action="${pageContext.request.contextPath}/<%=request.getContextPath()%>/StudentRegisterServlet" method="post" enctype="multipart/form-data">
        <input type="hidden" name="role" value="<%=role%>">

        <!-- Personal Details -->
        <div class="section-title">Personal Details</div>
        <div class="form-group"><i class="fa fa-user"></i><input type="text" name="name" required placeholder="Full Name"></div>
        <div class="form-group"><i class="fa fa-envelope"></i><input type="email" name="email" required placeholder="Email"></div>
        <div class="form-group"><i class="fa fa-lock"></i><input type="password" name="password" required placeholder="Password"></div>
        <div class="form-group"><i class="fa fa-phone"></i><input type="text" name="phone" required placeholder="Phone Number"></div>

        <% if("student".equals(role)){ %>
        <div class="section-title">Educational Details</div>
        <div class="form-group"><i class="fa fa-id-card"></i><input type="text" name="roll_no" required placeholder="Roll Number"></div>
        <div class="form-group"><i class="fa fa-graduation-cap"></i>
            <select name="course" required>
                <option value="">Select Course</option>
                <option>B.Tech</option><option>M.Tech</option><option>MBA</option><option>MCA</option>
            </select>
        </div>
        <div class="form-group"><i class="fa fa-book"></i>
            <select name="branch" required>
                <option value="">Select Branch</option>
                <option>CSE</option><option>ECE</option><option>EEE</option><option>ME</option><option>CE</option><option>IT</option>
            </select>
        </div>
        <div class="form-group"><i class="fa fa-lightbulb"></i><input type="text" name="skills" placeholder="Skills"></div>

        <div class="section-title">Uploads</div>
        <div class="form-group"><i class="fa fa-image"></i><input type="file" name="photo" required></div>
        <div class="form-group"><i class="fa fa-file-pdf"></i><input type="file" name="resume"></div>
        <% } %>

        <button type="submit" class="submit-btn">Register</button>

        <% if("student".equals(role)){ %>
            <p>Already have an account? <a href="login.jsp">Student Login</a></p>
        <% } else { %>
            <p>Already have an account? <a href="adminLogin.jsp">Admin Login</a></p>
        <% } %>
    </form>
</div>
</main>
</body>
</html>
