<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.university.placement.dao.DBConnection" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin Dashboard | Placement Support System</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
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
.card:hover { transform:translateY(-3px); box-shadow:0 10px 35px rgba(0,0,0,0.6);}
.card h2 { color:#64ffda; margin-bottom:15px; font-size:20px; border-left:4px solid #64ffda; padding-left:10px;}

/* Tables */
table { width:100%; border-collapse:collapse; margin-top:10px; font-size:14px; }
thead th { background:rgba(100,255,218,0.15); color:#64ffda; text-align:left; padding:10px; font-weight:600; font-size:13px;}
tbody td { padding:10px; border-bottom:1px solid rgba(255,255,255,0.1);}
tbody tr:nth-child(even) { background:rgba(255,255,255,0.02);}
tbody tr:hover { background:rgba(100,255,218,0.1); }

/* Buttons */
.button { border:none; padding:6px 12px; border-radius:6px; font-weight:600; cursor:pointer; font-size:13px; margin-right:5px; transition:0.3s; }
.button-verify { background:#64ffda; color:#0a192f; } .button-verify:hover { background:#52d8b2; }
.button-reject { background:#ff6b6b; color:#fff; } .button-reject:hover { background:#e55b5b; }
.button-add { background:#1e90ff; color:#fff; } .button-add:hover { background:#187bcd; }

/* Inputs */
input, select, textarea { background:rgba(255,255,255,0.1); border:none; border-radius:8px; color:#e6f1ff; padding:8px 10px; font-size:13px; }
input::placeholder { color:rgba(255,255,255,0.6); }

/* Status Badges */
.status-badge { padding:4px 10px; border-radius:8px; font-weight:600; font-size:12px; }
.status-applied { background:rgba(255,193,7,0.15); color:#ffc107; border:1px solid #ffc107; }
.status-approved { background:rgba(40,167,69,0.15); color:#28a745; border:1px solid #28a745; }
.status-rejected { background:rgba(220,53,69,0.15); color:#dc3545; border:1px solid #dc3545; }

.no-data { text-align:center; color:#ff6b6b; font-weight:600; margin-top:10px; }

@media(max-width:768px){ body{flex-direction:column;} .sidebar{width:100%; height:auto; flex-direction:row; overflow-x:auto;} .sidebar a{flex:1;text-align:center;margin-right:5px;} .main-content{padding:15px;} }
</style>
<script>
function showSection(id){
    const sections = document.querySelectorAll('.card');
    sections.forEach(sec=>sec.style.display='none');
    const active = document.getElementById(id);
    if(active){ active.style.display='block'; }
}
</script>
</head>
<body>

<div class="sidebar">
    <h2>Admin Panel</h2>
    <a href="javascript:void(0)" onclick="showSection('home')" class="active">Home</a>
    <a href="javascript:void(0)" onclick="showSection('add-placement')">Add Placement</a>
    <a href="javascript:void(0)" onclick="showSection('verified-students')">Verified Students</a>
    <a href="javascript:void(0)" onclick="showSection('unverified-students')">Unverified Students</a>
    <a href="javascript:void(0)" onclick="showSection('applied-students')">Applied Students</a>

   
    <a href="AllResumes.jsp">All Resumes</a>
</div>

<div class="main-content">

<header>
    <h1>Placement Dashboard</h1>
    <!-- Updated Logout -->
    <form action="adminLogin.jsp" method="post">
        <button type="submit">Logout</button>
    </form>
</header>

<div class="card" id="home" style="display:block; animation:fadeInUp 0.6s ease forwards;">
    <h2>Welcome Admin 👋</h2>
    <p style="margin-top:10px; line-height:1.6;">
        Manage all placements, student verifications, and applications efficiently from your Placement Support System dashboard.
    </p>

    <%
        int verifiedCount=0, unverifiedCount=0, placementsCount=0, applicationsCount=0;
        int companiesCount=0, studentsPlaced=0, pendingApplications=0;
        try(Connection con=DBConnection.getConnection()){
            ResultSet rs1=con.prepareStatement("SELECT COUNT(*) FROM students WHERE verified=1").executeQuery(); if(rs1.next()) verifiedCount=rs1.getInt(1); rs1.close();
            ResultSet rs2=con.prepareStatement("SELECT COUNT(*) FROM students WHERE verified=0").executeQuery(); if(rs2.next()) unverifiedCount=rs2.getInt(1); rs2.close();
            ResultSet rs3=con.prepareStatement("SELECT COUNT(*) FROM placements").executeQuery(); if(rs3.next()) placementsCount=rs3.getInt(1); rs3.close();
            ResultSet rs4=con.prepareStatement("SELECT COUNT(*) FROM student_applications").executeQuery(); if(rs4.next()) applicationsCount=rs4.getInt(1); rs4.close();
            ResultSet rs5=con.prepareStatement("SELECT COUNT(DISTINCT company) FROM placements").executeQuery(); if(rs5.next()) companiesCount=rs5.getInt(1); rs5.close();
            ResultSet rs6=con.prepareStatement("SELECT COUNT(*) FROM student_applications WHERE status='Approved'").executeQuery(); if(rs6.next()) studentsPlaced=rs6.getInt(1); rs6.close();
            ResultSet rs7=con.prepareStatement("SELECT COUNT(*) FROM student_applications WHERE status='Applied'").executeQuery(); if(rs7.next()) pendingApplications=rs7.getInt(1); rs7.close();
        } catch(Exception e){ e.printStackTrace(); }
    %>

    <div style="display:flex; flex-wrap:wrap; gap:20px; margin-top:20px;">
        <div class="animated-card" style="flex:1; min-width:150px; background:rgba(100,255,218,0.1); padding:20px; border-radius:12px; text-align:center; box-shadow:0 5px 20px rgba(0,0,0,0.3);">
            <h3 style="color:#64ffda;">Verified Students</h3>
            <p style="font-size:22px; font-weight:700;"><%=verifiedCount%></p>
        </div>
        <div class="animated-card" style="flex:1; min-width:150px; background:rgba(255,193,7,0.1); padding:20px; border-radius:12px; text-align:center; box-shadow:0 5px 20px rgba(0,0,0,0.3);">
            <h3 style="color:#ffc107;">Unverified Students</h3>
            <p style="font-size:22px; font-weight:700;"><%=unverifiedCount%></p>
        </div>
        <div class="animated-card" style="flex:1; min-width:150px; background:rgba(30,144,255,0.1); padding:20px; border-radius:12px; text-align:center; box-shadow:0 5px 20px rgba(0,0,0,0.3);">
            <h3 style="color:#1e90ff;">Placements</h3>
            <p style="font-size:22px; font-weight:700;"><%=placementsCount%></p>
        </div>
        <div class="animated-card" style="flex:1; min-width:150px; background:rgba(220,53,69,0.1); padding:20px; border-radius:12px; text-align:center; box-shadow:0 5px 20px rgba(0,0,0,0.3);">
            <h3 style="color:#dc3545;">Applications</h3>
            <p style="font-size:22px; font-weight:700;"><%=applicationsCount%></p>
        </div>
        <div class="animated-card" style="flex:1; min-width:150px; background:rgba(255,140,0,0.1); padding:20px; border-radius:12px; text-align:center; box-shadow:0 5px 20px rgba(0,0,0,0.3);">
            <h3 style="color:#ff8c00;">Companies Recruited</h3>
            <p style="font-size:22px; font-weight:700;"><%=companiesCount%></p>
        </div>
        <div class="animated-card" style="flex:1; min-width:150px; background:rgba(0,191,255,0.1); padding:20px; border-radius:12px; text-align:center; box-shadow:0 5px 20px rgba(0,0,0,0.3);">
            <h3 style="color:#00bfff;">Students Placed</h3>
            <p style="font-size:22px; font-weight:700;"><%=studentsPlaced%></p>
        </div>
        <div class="animated-card" style="flex:1; min-width:150px; background:rgba(199,21,133,0.1); padding:20px; border-radius:12px; text-align:center; box-shadow:0 5px 20px rgba(0,0,0,0.3);">
            <h3 style="color:#c71585;">Pending Applications</h3>
            <p style="font-size:22px; font-weight:700;"><%=pendingApplications%></p>
        </div>
    </div>

    <div style="margin-top:25px; display:flex; flex-direction:column; gap:20px;">
        <div class="animated-card" style="background:rgba(255,255,255,0.05); padding:20px; border-radius:12px; box-shadow:0 5px 20px rgba(0,0,0,0.3);">
            <h3>Recent Applications</h3>
            <%
                try(Connection con=DBConnection.getConnection()){
                    String recentQuery = "SELECT s.name, s.email, p.company, sa.status, sa.applied_date FROM student_applications sa " +
                                         "JOIN students s ON sa.student_email=s.email " +
                                         "JOIN placements p ON sa.placement_id=p.id ORDER BY sa.applied_date DESC LIMIT 5";
                    PreparedStatement ps = con.prepareStatement(recentQuery);
                    ResultSet rs = ps.executeQuery();
                    if(rs.isBeforeFirst()){
            %>
            <table>
            <thead>
            <tr><th>Student</th><th>Email</th><th>Company</th><th>Status</th><th>Applied Date</th></tr>
            </thead>
            <tbody>
            <%
                    while(rs.next()){
            %>
            <tr>
                <td><%=rs.getString("name")%></td>
                <td><%=rs.getString("email")%></td>
                <td><%=rs.getString("company")%></td>
                <td><span class="status-badge status-applied"><%=rs.getString("status")%></span></td>
                <td><%=rs.getTimestamp("applied_date")%></td>
            </tr>
            <%
                    }
            %>
            </tbody>
            </table>
            <% } else { %>
            <p class="no-data">No recent applications found.</p>
            <% } rs.close(); ps.close(); } catch(Exception e){ e.printStackTrace(); } %>
        </div>

        <div class="animated-card" style="background:rgba(255,255,255,0.05); padding:20px; border-radius:12px; box-shadow:0 5px 20px rgba(0,0,0,0.3);">
            <h3>Admin Tips & Notices</h3>
            <ul style="line-height:1.6; margin-top:10px;">
                <li>Verify new student registrations daily.</li>
                <li>Check upcoming placement deadlines.</li>
                <li>Update placement details as soon as they are available.</li>
                <li>Monitor student applications to ensure timely approvals.</li>
            </ul>
        </div>
    </div>
</div>


<!-- Add Placement Section -->
<div class="card" id="add-placement" style="display:none; padding:35px; background:rgba(255,255,255,0.08); box-shadow:0 10px 35px rgba(0,0,0,0.6); border-left:5px solid #1e90ff;">
    <h2 style="margin-bottom:25px;">Add New Placement</h2>

    <%-- Display success/error message --%>
    <%
        String placementMessage = null;
        if(session.getAttribute("placementMessage") != null){
            placementMessage = (String) session.getAttribute("placementMessage");
            session.removeAttribute("placementMessage");
        }
        if(placementMessage != null){
    %>
        <p style="padding:10px 15px; background:rgba(100,255,218,0.2); color:#64ffda; border-radius:8px; font-weight:600;"><%=placementMessage%></p>
    <%
        }
    %>

    <form action="AddPlacementServlet" method="post" style="display:flex; flex-direction:column; gap:20px;">
        <div style="display:flex; gap:20px; flex-wrap:wrap;">
            <input type="text" name="company" placeholder="Company Name" required style="flex:1; padding:15px; font-size:14px;">
            <input type="text" name="position" placeholder="Position / Role" required style="flex:1; padding:15px; font-size:14px;">
        </div>

        <div style="display:flex; gap:20px; flex-wrap:wrap;">
            <input type="text" name="eligibility" placeholder="Eligibility (e.g., CS, IT, CGPA>7)" required style="flex:1; padding:15px; font-size:14px;">
            <input type="text" name="location" placeholder="Location" required style="flex:1; padding:15px; font-size:14px;">
        </div>

        <div style="display:flex; gap:20px; flex-wrap:wrap;">
            <input type="text" name="package" placeholder="Package / CTC" required style="flex:1; padding:15px; font-size:14px;">
            <input type="text" name="tasks" placeholder="Tasks / Description" style="flex:1; padding:15px; font-size:14px;">
        </div>

        <div style="display:flex; gap:20px; flex-wrap:wrap;">
            <select name="type" required style="flex:1; padding:15px; font-size:14px;">
                <option value="Placement">Placement</option>
                <option value="Internship">Internship</option>
            </select>
            <input type="date" name="date" required style="flex:1; padding:15px; font-size:14px;">
        </div>

        <div style="display:flex; gap:20px; flex-wrap:wrap;">
            <input type="text" name="company_info" placeholder="Company Info" style="flex:1; padding:15px; font-size:14px;">

            <!-- Recruiter Dropdown -->
            <select name="recruiter_id" required style="flex:1; padding:15px; font-size:14px;">
                <option value="">Select Recruiter</option>
                <%
                    try(Connection con = DBConnection.getConnection()) {
                        PreparedStatement ps = con.prepareStatement("SELECT id, name FROM recruiters ORDER BY name ASC");
                        ResultSet rs = ps.executeQuery();
                        while(rs.next()){
                %>
                    <option value="<%=rs.getInt("id")%>"><%=rs.getString("name")%></option>
                <%
                        }
                        rs.close();
                        ps.close();
                    } catch(Exception e){
                        out.println("<option disabled>Error loading recruiters</option>");
                    }
                %>
            </select>
        </div>

        <button type="submit" class="button button-add" style="align-self:flex-start; padding:12px 25px; font-size:15px;">Add Placement</button>
    </form>
</div>
<!-- JS Fix: Keep Add Placement section visible after submission -->
<script>
window.onload = function(){
    const hash = window.location.hash.substring(1);
    if(hash === 'add-placement'){
        const sections = document.querySelectorAll('.card');
        sections.forEach(sec => sec.style.display='none');
        const active = document.getElementById('add-placement');
        if(active) active.style.display='block';
    }
};
</script>



<!-- Verified Students -->
<div class="card" id="verified-students" style="display:none;">
<h2>Verified Students</h2>
<%
try(Connection con = DBConnection.getConnection()) {
    PreparedStatement ps = con.prepareStatement("SELECT * FROM students WHERE verified=1 ORDER BY id ASC");
    ResultSet rs = ps.executeQuery();
    if(rs.isBeforeFirst()){
%>
<table>
<thead>
<tr><th>Name</th><th>Email</th><th>Roll No</th><th>Course / Branch</th><th>Phone</th><th>Resume</th><th>Action</th></tr>
</thead>
<tbody>
<%
while(rs.next()){
%>
<tr>
<td><%= rs.getString("name") %></td>
<td><%= rs.getString("email") %></td>
<td><%= rs.getString("roll_no") %></td>
<td><%= rs.getString("course") %> / <%= rs.getString("branch") %></td>
<td><%= rs.getString("phone") %></td>
<td><% if(rs.getString("resume") != null && !rs.getString("resume").isEmpty()){ %>
<a href="uploads/<%= rs.getString("resume") %>" target="_blank" style="color:#64ffda;">View</a>
<% } else { %>N/A<% } %></td>
<td>
<form action="DeleteStudentServlet" method="post" style="display:inline-block;">
<input type="hidden" name="id" value="<%= rs.getInt("id") %>">
<button type="submit" class="button button-reject">Remove</button>
</form>
</td>
</tr>
<% } %>
</tbody>
</table>
<% } else { %>
<p class="no-data">No verified students found.</p>
<% } rs.close(); ps.close(); } catch(Exception e){ e.printStackTrace(); } %>
</div>

<!-- Unverified Students -->
<div class="card" id="unverified-students" style="display:none;">
<h2>Unverified Students</h2>
<%
try(Connection con = DBConnection.getConnection()) {
    PreparedStatement ps = con.prepareStatement("SELECT * FROM students WHERE verified=0 ORDER BY id ASC");
    ResultSet rs = ps.executeQuery();
    if(rs.isBeforeFirst()){
%>
<table>
<thead>
<tr><th>Name</th><th>Email</th><th>Roll No</th><th>Course / Branch</th><th>Phone</th><th>Action</th></tr>
</thead>
<tbody>
<%
while(rs.next()){
%>
<tr>
<td><%= rs.getString("name") %></td>
<td><%= rs.getString("email") %></td>
<td><%= rs.getString("roll_no") %></td>
<td><%= rs.getString("course") %> / <%= rs.getString("branch") %></td>
<td><%= rs.getString("phone") %></td>
<td>
<form action="VerifyStudentServlet" method="post" style="display:inline-block;">
<input type="hidden" name="id" value="<%= rs.getInt("id") %>">
<button type="submit" class="button button-verify">Verify</button>
</form>
</td>
</tr>
<% } %>
</tbody>
</table>
<% } else { %>
<p class="no-data">No unverified students found.</p>
<% } rs.close(); ps.close(); } catch(Exception e){ e.printStackTrace(); } %>
</div>
<!-- Applied Students -->
<div class="card" id="applied-students" style="display:none;">
    <h2>All Applied Students</h2>
<%
try(Connection con = DBConnection.getConnection()) {

    String query = "SELECT sa.id AS application_id, sa.status, sa.applied_date, " +
                   "s.name, s.email, s.resume, " +
                   "p.company " +
                   "FROM student_applications sa " +
                   "LEFT JOIN students s ON sa.student_email = s.email " +
                   "LEFT JOIN placements p ON sa.placement_id = p.id " +
                   "ORDER BY sa.applied_date DESC";

    PreparedStatement ps = con.prepareStatement(query);
    ResultSet rs = ps.executeQuery();

    if(rs.isBeforeFirst()){
%>
<table>
    <thead>
        <tr>
            <th>Name</th>
            <th>Email</th>
            <th>Company</th>
            <th>Resume</th>
            <th>Status</th>
            <th>Applied Date</th>
        </tr>
    </thead>
    <tbody>
<%
        while(rs.next()){
            String name = rs.getString("name");
            String email = rs.getString("email");
            String company = rs.getString("company");
            String status = rs.getString("status");
            String resumeFile = rs.getString("resume");
            String badgeClass = "status-applied";

            if("Approved".equalsIgnoreCase(status)) badgeClass = "status-approved";
            else if("Rejected".equalsIgnoreCase(status)) badgeClass = "status-rejected";
%>
        <tr>
            <td><%= (name != null) ? name : "N/A" %></td>
            <td><%= (email != null) ? email : "N/A" %></td>
            <td><%= (company != null) ? company : "Not Assigned" %></td>
<td>
<% if(email != null){ %>
    <a href="ResumeViewServlet?email=<%=email%>" target="_blank" 
       style="color:#64ffda; text-decoration:underline;">
       View
    </a>
<% } else { %>
    Not Uploaded
<% } %>
</td>



            <td><span class="status-badge <%= badgeClass %>"><%= status %></span></td>
            <td><%= rs.getTimestamp("applied_date") %></td>
        </tr>
<%
        } // end while
%>
    </tbody>
</table>
<% 
    } else { 
%>
    <p class="no-data">No students have applied yet.</p>
<% 
    } 
    rs.close();
    ps.close();
} catch(Exception e){
    e.printStackTrace();
    out.println("<p style='color:red;'>Error fetching applied students: " + e.getMessage() + "</p>");
}
%>
</div>




</body>
</html>
