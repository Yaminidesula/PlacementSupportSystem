<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.university.placement.dao.DBConnection" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page session="false" %>

<%
    HttpSession session = request.getSession(false);
    if(session == null || session.getAttribute("adminEmail") == null){
        response.sendRedirect("adminLogin.jsp?error=Please login as admin");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Unverified Students</title>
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
button.action-btn{padding:6px 12px;border:none;border-radius:5px;color:#fff;font-weight:600;cursor:pointer;margin-right:5px;}
.verify-btn{background:#2ecc71;} .verify-btn:hover{background:#27ae60;}
.edit-btn{background:#3498db;} .edit-btn:hover{background:#2980b9;}
.delete-btn{background:#e74c3c;} .delete-btn:hover{background:#c0392b;}
.back-btn{display:inline-block;margin-bottom:15px;padding:10px 20px;background:linear-gradient(90deg,#2e8b57,#4CAF50);color:#fff;border-radius:6px;text-decoration:none;font-weight:600;transition:0.3s;}
.back-btn:hover{background:linear-gradient(90deg,#4CAF50,#2e8b57);transform:scale(1.05);}

/* Modal styles */
.modal{display:none;position:fixed;z-index:1000;left:0;top:0;width:100%;height:100%;overflow:auto;background:rgba(0,0,0,0.5);}
.modal-content{background:#fff;margin:10% auto;padding:20px;border-radius:10px;max-width:500px;position:relative;}
.close{position:absolute;top:10px;right:15px;font-size:22px;font-weight:bold;color:#333;cursor:pointer;}
input, select{width:100%;padding:8px;margin:8px 0;border:1px solid #ccc;border-radius:5px;}
button.submit-btn{background:#2e8b57;color:#fff;width:100%;padding:10px;border:none;border-radius:6px;font-weight:600;cursor:pointer;}
button.submit-btn:hover{background:#4CAF50;}
</style>
<script>
function openEditModal(id,name,email,roll,course,branch,phone){
    document.getElementById('editId').value = id;
    document.getElementById('editName').value = name;
    document.getElementById('editEmail').value = email;
    document.getElementById('editRoll').value = roll;
    document.getElementById('editCourse').value = course;
    document.getElementById('editBranch').value = branch;
    document.getElementById('editPhone').value = phone;
    document.getElementById('editModal').style.display='block';
}
function openDeleteModal(id){
    document.getElementById('deleteId').value = id;
    document.getElementById('deleteModal').style.display='block';
}
function closeModal(modalId){
    document.getElementById(modalId).style.display='none';
}
</script>
</head>
<body>
<header>
<span>Unverified Students</span>
<a class="back-btn" href="adminDashboard.jsp">← Back to Dashboard</a>
</header>

<div class="container">
<h2>Pending Verification</h2>
<table>
<tr><th>ID</th><th>Name</th><th>Email</th><th>Roll No</th><th>Course</th><th>Branch</th><th>Phone</th><th>Actions</th></tr>
<%
try{
    Connection con = DBConnection.getConnection();
    PreparedStatement ps = con.prepareStatement("SELECT * FROM students WHERE verified=0 ORDER BY id ASC");
    ResultSet rs = ps.executeQuery();
    while(rs.next()){
        int id = rs.getInt("id");
        String name = rs.getString("name");
        String email = rs.getString("email");
        String roll = rs.getString("roll_no");
        String course = rs.getString("course");
        String branch = rs.getString("branch");
        String phone = rs.getString("phone");
%>
<tr>
<td><%=id%></td>
<td><%=name%></td>
<td><%=email%></td>
<td><%=roll%></td>
<td><%=course%></td>
<td><%=branch%></td>
<td><%=phone%></td>
<td>
<form action="${pageContext.request.contextPath}/VerifyStudentServlet" method="post" style="display:inline-block;">
<input type="hidden" name="id" value="<%=id%>">
<button class="action-btn verify-btn" type="submit">Verify</button>
</form>
<button class="action-btn edit-btn" onclick="openEditModal('<%=id%>','<%=name%>','<%=email%>','<%=roll%>','<%=course%>','<%=branch%>','<%=phone%>')">Edit</button>
<button class="action-btn delete-btn" onclick="openDeleteModal('<%=id%>')">Remove</button>
</td>
</tr>
<%
    }
    rs.close(); ps.close(); con.close();
} catch(Exception e){ e.printStackTrace(); }
%>
</table>
</div>

<!-- Edit Modal -->
<div id="editModal" class="modal">
<div class="modal-content">
<span class="close" onclick="closeModal('editModal')">&times;</span>
<h3>Edit Student</h3>
<form action="${pageContext.request.contextPath}/EditStudentServlet" method="post">
<input type="hidden" name="id" id="editId">
<label>Name</label><input type="text" name="name" id="editName" required>
<label>Email</label><input type="email" name="email" id="editEmail" required>
<label>Roll No</label><input type="text" name="roll_no" id="editRoll" required>
<label>Course</label><input type="text" name="course" id="editCourse" required>
<label>Branch</label><input type="text" name="branch" id="editBranch" required>
<label>Phone</label><input type="text" name="phone" id="editPhone" required>
<button class="submit-btn" type="submit">Update</button>
</form>
</div>
</div>

<!-- Delete Modal -->
<div id="deleteModal" class="modal">
<div class="modal-content">
<span class="close" onclick="closeModal('deleteModal')">&times;</span>
<h3>Confirm Delete</h3>
<p>Are you sure you want to remove this student?</p>
<form action="${pageContext.request.contextPath}/DeleteStudentServlet" method="post">
<input type="hidden" name="id" id="deleteId">
<button class="submit-btn" type="submit">Yes, Delete</button>
</form>
</div>
</div>

</body>
</html>
