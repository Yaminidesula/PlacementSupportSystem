<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.university.placement.dao.DBConnection" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page session="false" %>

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
<title>Update Semester Results</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
<style>
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #0a192f, #112240);
    color: #e6f1ff;
    margin: 0;
    padding: 20px;
}
h2 { color: #64ffda; margin-bottom: 20px; text-align:center; }
.container {
    background: rgba(255,255,255,0.05);
    padding: 30px;
    border-radius: 15px;
    max-width: 700px;
    margin: 0 auto 50px auto;
    box-shadow: 0 8px 20px rgba(0,0,0,0.3);
}
input, select {
    width: 100%;
    padding: 10px;
    margin: 8px 0;
    border-radius: 6px;
    border: none;
}
button {
    padding: 12px 25px;
    background: #64ffda;
    color: #0a192f;
    font-weight: 600;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    transition: 0.3s;
}
button:hover { background: #52e0c4; transform: scale(1.05); }
</style>
</head>
<body>
<div class="container">
<h2>Update Semester Results</h2>

<%
String message = "";
if(request.getMethod().equalsIgnoreCase("POST")){
    try {
        int semester = Integer.parseInt(request.getParameter("semester"));
        String subject = request.getParameter("subject");
        int marks = Integer.parseInt(request.getParameter("marks"));
        String grade = request.getParameter("grade");
        String year = request.getParameter("year");

        Connection con = DBConnection.getConnection();

        // Check if result already exists for same semester and subject
        PreparedStatement check = con.prepareStatement(
            "SELECT id FROM semester_results WHERE student_email=? AND semester=? AND subject=?"
        );
        check.setString(1, email);
        check.setInt(2, semester);
        check.setString(3, subject);
        ResultSet rsCheck = check.executeQuery();

        if(rsCheck.next()){
            // Update existing result
            int id = rsCheck.getInt("id");
            PreparedStatement psUpdate = con.prepareStatement(
                "UPDATE semester_results SET marks=?, grade=?, year=? WHERE id=?"
            );
            psUpdate.setInt(1, marks);
            psUpdate.setString(2, grade);
            psUpdate.setString(3, year);
            psUpdate.setInt(4, id);
            psUpdate.executeUpdate();
            psUpdate.close();
            message = "Semester result updated successfully!";
        } else {
            // Insert new result
            PreparedStatement psInsert = con.prepareStatement(
                "INSERT INTO semester_results(student_email, semester, subject, marks, grade, year) VALUES(?,?,?,?,?,?)"
            );
            psInsert.setString(1, email);
            psInsert.setInt(2, semester);
            psInsert.setString(3, subject);
            psInsert.setInt(4, marks);
            psInsert.setString(5, grade);
            psInsert.setString(6, year);
            psInsert.executeUpdate();
            psInsert.close();
            message = "Semester result added successfully!";
        }

        rsCheck.close();
        check.close();
        con.close();
    } catch(Exception e){
        message = "Error: " + e.getMessage();
        e.printStackTrace();
    }
}
if(!message.isEmpty()){
%>
<p style="color:#64ffda; text-align:center;"><%= message %></p>
<%
}
%>

<form method="post">
    <label>Semester:</label>
    <input type="number" name="semester" required min="1" max="12">

    <label>Subject:</label>
    <input type="text" name="subject" required>

    <label>Marks:</label>
    <input type="number" name="marks" required min="0" max="100">

    <label>Grade:</label>
    <input type="text" name="grade" required>

    <label>Year:</label>
    <input type="text" name="year" required>

    <button type="submit">Save Result</button>
</form>

<p style="text-align:center; margin-top:20px;">
    <a href="studentProfile.jsp" class="update-btn">Back to Profile</a>
</p>

</div>
</body>
</html>
