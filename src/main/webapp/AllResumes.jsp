<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.university.placement.dao.DBConnection" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>All Resumes | Placement Support System</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
<style>
/* ===== Body & Typography ===== */
body {
    font-family: 'Poppins', sans-serif;
    background: #0a192f;
    color: #e6f1ff;
    margin: 0;
    padding: 20px;
}

h1 {
    color: #64ffda;
    font-size: 34px;
    margin-bottom: 30px;
    text-align: center;
    text-shadow: 0 0 10px rgba(100,255,218,0.8);
}

/* ===== Table Container ===== */
.table-container {
    padding: 20px;
    border-radius: 15px;
    overflow-x: auto;
    background: rgba(255,255,255,0.05);
    border: 2px solid rgba(100,255,218,0.3);
    box-shadow: 0 0 25px rgba(100,255,218,0.2);
    animation: glow 2s infinite alternate;
}

/* ===== Glow Animation ===== */
@keyframes glow {
    0% { box-shadow: 0 0 15px rgba(100,255,218,0.2), 0 0 25px rgba(100,255,218,0.1); }
    50% { box-shadow: 0 0 25px rgba(100,255,218,0.4), 0 0 35px rgba(100,255,218,0.2); }
    100% { box-shadow: 0 0 15px rgba(100,255,218,0.2), 0 0 25px rgba(100,255,218,0.1); }
}

/* ===== Table Styling ===== */
table {
    width: 100%;
    border-collapse: separate;
    border-spacing: 0;
    font-size: 15px;
    table-layout: fixed;
    overflow: hidden;
    border-radius: 12px;
}

/* Header */
thead th {
    background: linear-gradient(120deg, #64ffda, #1e90ff);
    color: #0a192f;
    text-align: left;
    padding: 16px 20px;
    font-weight: 700;
    border-top-left-radius: 12px;
    border-top-right-radius: 12px;
    box-shadow: inset 0 -2px 0 rgba(255,255,255,0.2);
}

/* Rows */
tbody tr {
    transition: all 0.3s ease-in-out;
}

tbody td {
    padding: 14px 18px;
    border-bottom: 1px solid rgba(100,255,218,0.2);
    word-wrap: break-word;
}

tbody tr:nth-child(even) {
    background: rgba(255,255,255,0.03);
}

tbody tr:hover {
    background: rgba(100,255,218,0.12);
    transform: scale(1.01);
}

/* ===== Resume Button ===== */
a.view-resume {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    padding: 6px 12px;
    background: #1e90ff;
    color: #fff;
    border-radius: 6px;
    font-weight: 500;
    text-decoration: none;
    transition: 0.3s;
}

a.view-resume:hover {
    background: #64ffda;
    color: #0a192f;
}

a.view-resume::before {
    content: url('https://img.icons8.com/color/16/pdf.png');
}

/* ===== No Data ===== */
.no-data {
    text-align: center;
    color: #ff6b6b;
    font-weight: 600;
    margin-top: 20px;
    font-size: 18px;
}

/* ===== Responsive ===== */
@media(max-width:768px) {
    .table-container { padding: 15px; }
    h1 { font-size: 28px; }
    table, thead, tbody, th, td, tr { display: block; }
    thead tr { display: none; }
    tbody td {
        display: flex;
        justify-content: space-between;
        padding: 10px 0;
        border-bottom: 1px solid rgba(255,255,255,0.1);
    }
    tbody td::before {
        content: attr(data-label);
        font-weight: 600;
        color: #64ffda;
        width: 40%;
    }
    tbody td a.view-resume {
        margin-left: auto;
    }
}
</style>
</head>
<body>

<h1>All Student Resumes</h1>

<div class="table-container">
<%
try(Connection con = DBConnection.getConnection()) {
    String query = "SELECT s.name, s.resume FROM students s WHERE s.resume IS NOT NULL ORDER BY s.name ASC";
    PreparedStatement ps = con.prepareStatement(query);
    ResultSet rs = ps.executeQuery();

    if(rs.isBeforeFirst()){
%>
<table>
<thead>
<tr>
<th>Student Name</th>
<th>Resume</th>
</tr>
</thead>
<tbody>
<%
    while(rs.next()){
        String resumeFile = rs.getString("resume");
%>
<tr>
<td data-label="Student Name"><%= rs.getString("name") %></td>
<td data-label="Resume">
<a class="view-resume" href="uploads/<%= resumeFile %>" target="_blank">
View Resume
</a>
</td>
</tr>
<%
    }
%>
</tbody>
</table>
<% } else { %>
<p class="no-data">No student resumes uploaded yet.</p>
<% } rs.close(); ps.close(); } catch(Exception e){ e.printStackTrace(); } %>
</div>

</body>
</html>
