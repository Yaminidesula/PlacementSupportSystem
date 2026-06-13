<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.university.placement.dao.DBConnection" %>
<%@ page session="true" %>
<%
    // Only allow recruiter or admin
    String userRole = (String) session.getAttribute("userRole");
    if(userRole == null || !(userRole.equals("recruiter") || userRole.equals("admin"))){
        response.sendRedirect(".jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Recruiter Dashboard | Placement Support System</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
<style>
* { box-sizing:border-box; margin:0; padding:0; font-family:'Poppins', sans-serif; }
body { display:flex; min-height:100vh; background:#0a192f; color:#e6f1ff; }

/* Sidebar */
.sidebar { width:250px; background:#112240; padding:20px; display:flex; flex-direction:column; position:sticky; top:0; height:100vh; box-shadow:2px 0 10px rgba(0,0,0,0.5);}
.sidebar h2 { color:#64ffda; text-align:center; margin-bottom:30px; font-size:22px; text-shadow:0 0 5px rgba(100,255,218,0.4);}
.sidebar a { color:#e6f1ff; text-decoration:none; padding:12px 15px; margin-bottom:10px; border-radius:8px; display:block; transition:0.3s;}
.sidebar a:hover, .sidebar a.active { background:#64ffda; color:#0a192f; }

/* Main Content */
.main-content { flex:1; padding:30px; display:flex; flex-direction:column; gap:30px; }

/* Header */
header { display:flex; justify-content:space-between; align-items:center; margin-bottom:20px; }
header h1 { color:#64ffda; font-size:28px; text-shadow:0 0 5px rgba(100,255,218,0.4); }
header form button { background:#ff6b6b; border:none; padding:8px 16px; border-radius:6px; font-weight:600; color:#fff; cursor:pointer; transition:0.3s;}
header form button:hover { background:#e55b5b; }

/* Cards */
.card { background:rgba(255,255,255,0.05); border-radius:16px; padding:25px; box-shadow:0 8px 25px rgba(0,0,0,0.4); transition:0.3s; }
.card:hover { transform:translateY(-3px); box-shadow:0 10px 35px rgba(0,0,0,0.6); }
.card h2 { color:#64ffda; margin-bottom:15px; font-size:20px; border-left:4px solid #64ffda; padding-left:10px;}

/* Table */
.table-container { overflow-x:auto; }
table { width:100%; border-collapse:collapse; font-size:14px; }
thead th { background: rgba(100,255,218,0.15); color:#64ffda; text-align:left; padding:12px 15px; font-weight:600; font-size:14px; border-radius:6px 6px 0 0;}
tbody td { padding:12px 15px; border-bottom:1px solid rgba(255,255,255,0.1);}
tbody tr:nth-child(even) { background: rgba(255,255,255,0.02);}
tbody tr:hover { background: rgba(100,255,218,0.1); transition:0.3s;}
a.view-btn, a.download-btn {
    display:inline-block; padding:6px 12px; margin-right:5px; border-radius:5px; font-weight:500; font-size:13px; text-decoration:none; transition:0.3s;
}
a.view-btn { background:#1e90ff; color:#fff; }
a.view-btn:hover { background:#187bcd; }
a.download-btn { background:#28a745; color:#fff; }
a.download-btn:hover { background:#218838; }
.no-data { text-align:center; color:#ff6b6b; font-weight:600; margin-top:15px; font-size:16px; }

@media(max-width:768px){
    body{flex-direction:column;}
    .sidebar{width:100%; height:auto; flex-direction:row; overflow-x:auto;}
    .sidebar a{flex:1;text-align:center;margin-right:5px;}
    .main-content{padding:15px;}
    table, thead, tbody, th, td, tr { display: block; }
    thead tr { display:none; }
    tbody td { display:flex; justify-content:space-between; padding:10px 0; border-bottom:1px solid rgba(255,255,255,0.1); }
    tbody td::before { content: attr(data-label); font-weight:600; color:#64ffda; }
}
</style>
<script>
function showSection(id){
    const sections = document.querySelectorAll('.card');
    sections.forEach(sec => sec.style.display='none');
    const active = document.getElementById(id);
    if(active) active.style.display='block';
    
    // remove active from sidebar
    const links = document.querySelectorAll('.sidebar a');
    links.forEach(link => link.classList.remove('active'));
    const activeLink = Array.from(links).find(l => l.getAttribute('onclick')?.includes(id));
    if(activeLink) activeLink.classList.add('active');
}
</script>
</head>
<body>

<div class="sidebar">
    <h2>Recruiter Panel</h2>
    <a href="javascript:void(0)" onclick="showSection('home')" class="active">Home</a>
    <a href="javascript:void(0)" onclick="showSection('assigned-placements')">Assigned Placements</a>
    <a href="javascript:void(0)" onclick="showSection('all-resumes')">All Resumes</a>
</div>

<div class="main-content">
<header>
    <h1>Recruiter Dashboard</h1>
    <form action="logout.jsp" method="post">
        <button type="submit">Logout</button>
    </form>
</header>

<!-- Home Section -->
<div class="card" id="home" style="display:block;">
    <h2>Welcome Recruiter 👋</h2>
    <p>Manage assigned placements and access student resumes from here.</p>
</div>

<!-- Assigned Placements -->
<div class="card" id="assigned-placements" style="display:none;">
    <h2>Your Assigned Placements</h2>
    <%
        try(Connection con = DBConnection.getConnection()){
            String q = "SELECT p.company, p.position, p.location, p.package, p.deadline FROM placements p JOIN recruiter_assignments ra ON p.id=ra.placement_id WHERE ra.recruiter_id=?";
            PreparedStatement ps = con.prepareStatement(q);
            ps.setInt(1, (Integer)session.getAttribute("userId")); // recruiter ID
            ResultSet rs = ps.executeQuery();
            if(rs.isBeforeFirst()){
    %>
    <div class="table-container">
    <table>
        <thead>
            <tr>
                <th>Company</th>
                <th>Position</th>
                <th>Location</th>
                <th>Package</th>
                <th>Deadline</th>
            </tr>
        </thead>
        <tbody>
        <%
            while(rs.next()){
        %>
            <tr>
                <td data-label="Company"><%= rs.getString("company") %></td>
                <td data-label="Position"><%= rs.getString("position") %></td>
                <td data-label="Location"><%= rs.getString("location") %></td>
                <td data-label="Package"><%= rs.getString("package") %></td>
                <td data-label="Deadline"><%= rs.getDate("deadline") %></td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
    </div>
    <%
            } else {
    %>
    <p class="no-data">No placements assigned to you yet.</p>
    <%
            }
            rs.close(); ps.close();
        } catch(Exception e){ e.printStackTrace(); }
    %>
</div>

<!-- All Resumes Section -->
<div class="card" id="all-resumes" style="display:none;">
    <h2>All Student Resumes</h2>
    <div class="table-container">
    <%
        try(Connection con = DBConnection.getConnection()){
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
                    <a href="uploads/<%= resumeFile %>" target="_blank" class="view-btn">View</a>
                    <a href="uploads/<%= resumeFile %>" download class="download-btn">Download</a>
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
</div>

</div>
</body>
</html>
