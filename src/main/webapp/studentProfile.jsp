<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.university.placement.dao.DBConnection" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page session="false" %>

<%
    HttpSession session = request.getSession(false);
    if(session == null || session.getAttribute("userEmail") == null 
       || !"student".equals(session.getAttribute("userRole"))) {
        // Redirect to login page if session invalid
        response.sendRedirect("login.jsp?error=Please login");
        return;
    }

    String email = session.getAttribute("userEmail").toString();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>My Profile</title>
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
.profile-container {
    background: rgba(255,255,255,0.05);
    padding: 30px;
    border-radius: 15px;
    max-width: 700px;
    margin: 0 auto 50px auto;
    box-shadow: 0 8px 20px rgba(0,0,0,0.3);
}
.profile-container p { font-size: 16px; margin: 10px 0; }
.profile-container strong { color: #64ffda; }
.profile-photo {
    display: block;
    margin: 0 auto 20px auto;
    width: 150px;
    height: 150px;
    border-radius: 50%;
    object-fit: cover;
    border: 3px solid #64ffda;
}
.resume-link, .qualification-link {
    display: block;
    margin: 10px 0;
    color: #64ffda;
    text-decoration: none;
    font-weight: 600;
}
.resume-link:hover, .qualification-link:hover {
    color: #52e0c4;
    text-decoration: underline;
}
.update-btn {
    display: block;
    margin: 25px auto 0 auto;
    padding: 12px 25px;
    background: #64ffda;
    color: #0a192f;
    font-weight: 600;
    text-align: center;
    border-radius: 8px;
    text-decoration: none;
    transition: 0.3s;
}
.update-btn:hover { background: #52e0c4; transform: scale(1.05); }

/* Semester Results Table */
table {
    width: 100%;
    border-collapse: collapse;
    background: rgba(255,255,255,0.05);
    border-radius: 12px;
    overflow: hidden;
    box-shadow: 0 8px 25px rgba(100, 255, 218, 0.1);
    margin-bottom: 50px;
}
th, td { padding: 12px 15px; text-align: left; border-bottom: 1px solid rgba(100, 255, 218, 0.2); font-size: 14px; }
th { background: rgba(100, 255, 218, 0.2); color: #64ffda; font-weight: 600; text-transform: uppercase; }
tr:hover { background: rgba(100, 255, 218, 0.1); transition: 0.2s ease; }
</style>
</head>
<body>
<div class="profile-container">
<%
    try {
        Connection con = DBConnection.getConnection();

        // Fetch student profile
        PreparedStatement ps = con.prepareStatement("SELECT * FROM students WHERE email=?");
        ps.setString(1, email);
        ResultSet rs = ps.executeQuery();

        if(rs.next()) {
            String name = rs.getString("name");
            String roll = rs.getString("roll_no");
            String course = rs.getString("course");
            String branch = rs.getString("branch");
            String phone = rs.getString("phone");
            String photo = rs.getString("photo");
            String resume = rs.getString("resume");
            String qualification = rs.getString("qualification");
%>

<h2>My Profile</h2>

<% if(photo != null && !photo.isEmpty()){ %>
    <img src="<%= photo %>" alt="Profile Photo" class="profile-photo">
<% } %>

<p><strong>Name:</strong> <%= name %></p>
<p><strong>Email:</strong> <%= email %></p>
<p><strong>Roll No:</strong> <%= roll != null ? roll : "N/A" %></p>
<p><strong>Course:</strong> <%= course != null ? course : "N/A" %></p>
<p><strong>Branch:</strong> <%= branch != null ? branch : "N/A" %></p>
<p><strong>Phone:</strong> <%= phone != null ? phone : "N/A" %></p>

<% if(qualification != null && !qualification.isEmpty()){ %>
    <p><strong>Educational Qualification:</strong> 
        <a href="<%= qualification %>" target="_blank" class="qualification-link">View/Download</a>
    </p>
<% } %>

<% if(resume != null && !resume.isEmpty()){ %>
    <p><strong>Resume:</strong> 
        <a href="<%= resume %>" target="_blank" class="resume-link">View/Download</a>
    </p>
<% } %>

<p style="text-align:center; margin-top:20px;">
    <a href="updateProfile.jsp" class="update-btn">Update Profile</a>
</p>

<%
        } else {
            out.println("<p>No profile found for your account.</p>");
        }
        rs.close();
        ps.close();

        // Fetch semester results
        PreparedStatement psResults = con.prepareStatement(
            "SELECT semester, subject, marks, grade, year FROM semester_results WHERE student_email=? ORDER BY semester ASC"
        );
        psResults.setString(1, email);
        ResultSet rsResults = psResults.executeQuery();
%>

<h2>Semester Results</h2>
<table>
    <tr>
        <th>Semester</th>
        <th>Subject</th>
        <th>Marks</th>
        <th>Grade</th>
        <th>Year</th>
    </tr>

<%
    boolean hasResults = false;
    while(rsResults.next()){
        hasResults = true;
%>
    <tr>
        <td><%= rsResults.getInt("semester") %></td>
        <td><%= rsResults.getString("subject") %></td>
        <td><%= rsResults.getInt("marks") %></td>
        <td><%= rsResults.getString("grade") %></td>
        <td><%= rsResults.getString("year") %></td>
    </tr>
<%
    }
    if(!hasResults){
%>
    <tr><td colspan="5" style="text-align:center;">No results found</td></tr>
<%
    }
    rsResults.close();
    psResults.close();
    con.close();
    } catch(Exception e){
        out.println("<p style='color:red;'>Error: "+ e.getMessage() +"</p>");
    }
%>
</table>

<p style="text-align:center; margin-top:20px;">
    <a href="updateSemesterResults.jsp" class="update-btn">Update Semester Results</a>
</p>

<p style="text-align:center; margin-top:20px;">
    <a href="StudentDashboard.jsp" class="update-btn">Back to Dashboard</a>
</p>

</div>
</body>
</html>
