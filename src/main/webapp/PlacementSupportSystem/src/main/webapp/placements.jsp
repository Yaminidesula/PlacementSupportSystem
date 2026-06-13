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
    String name = session.getAttribute("userName").toString();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Available Placements</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
<style>
body { font-family: 'Poppins', sans-serif; background: linear-gradient(135deg,#0a192f,#112240); color: #e6f1ff; margin:0; padding:0; }
header { background: rgba(17,34,64,0.95); padding:20px 40px; display:flex; justify-content:space-between; align-items:center; border-bottom:2px solid #64ffda;}
header a { color:#0a192f; text-decoration:none; background:#64ffda; padding:10px 20px; border-radius:8px; font-weight:600; transition:0.3s; }
header a:hover { background:#52e0c4; transform:scale(1.05); }
.container { max-width:1200px; margin:40px auto; padding:20px; }
h2 { font-size:28px; color:#64ffda; text-align:center; margin-bottom:40px; }
.card-grid { display:grid; grid-template-columns:repeat(auto-fit,minmax(300px,1fr)); gap:25px; }
.card { background: rgba(255,255,255,0.05); padding:25px; border-radius:15px; box-shadow:0 8px 25px rgba(0,0,0,0.3); transition:all 0.3s ease; }
.card:hover { transform:translateY(-7px) scale(1.02); box-shadow:0 12px 35px rgba(0,0,0,0.45); }
.card h3 { font-size:22px; color:#64ffda; margin-bottom:10px; }
.card p { font-size:14px; color:#ccd6f6; margin:6px 0; }
.card strong { color:#64ffda; }
.apply-btn { display:inline-block; margin-top:15px; background:#64ffda; color:#0a192f; padding:10px 18px; border-radius:8px; font-weight:600; border:none; cursor:pointer; transition:0.3s; }
.apply-btn:hover { background:#52e0c4; transform:scale(1.05); }
.back-btn { display:inline-block; margin-bottom:30px; background:#64ffda; color:#0a192f; padding:10px 20px; border-radius:8px; font-weight:600; text-decoration:none; transition:0.3s; }
.back-btn:hover { background:#52e0c4; transform:scale(1.05); }
@media(max-width:768px){ .card-grid { grid-template-columns:1fr; } header { flex-direction:column; text-align:center; } }
</style>
</head>
<body>

<header>
    <span><i class="fas fa-briefcase"></i> Available Placements - <%= name %></span>
    <a href="logout.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a>
</header>

<div class="container">
    <a href="StudentDashboard.jsp" class="back-btn"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
    <h2>Available Placement & Internship Opportunities</h2>

    <div class="card-grid">
        <%
            try {
                Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement("SELECT * FROM placements");
                ResultSet rs = ps.executeQuery();

                while(rs.next()) {
                    int placementId = rs.getInt("id");
                    String company = rs.getString("company");
                    String position = rs.getString("position");
                    String eligibility = rs.getString("eligibility");
                    String pkg = rs.getString("package");
                    String location = rs.getString("location");
                    String type = rs.getString("type");
                    String date = rs.getString("date");
        %>
        <div class="card">
            <h3><i class="fas fa-building"></i> <%= company %></h3>
            <p><strong>Position:</strong> <%= position %></p>
            <p><strong>Eligibility:</strong> <%= eligibility %></p>
            <p><strong>Package:</strong> <%= pkg != null ? pkg : "N/A" %> LPA</p>
            <p><strong>Location:</strong> <%= location != null ? location : "Not specified" %></p>
            <p><strong>Type:</strong> <%= type %></p>
            <p><strong>Date:</strong> <%= date %></p>

            <!-- Apply Form -->
            <form action="${pageContext.request.contextPath}/ApplyPlacementServlet" method="post">
                <input type="hidden" name="placementId" value="<%= placementId %>">
                <button type="submit" class="apply-btn"><i class="fas fa-paper-plane"></i> Apply</button>
            </form>
        </div>
        <%
                }
                rs.close(); ps.close(); con.close();
            } catch(Exception e) {
                out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
            }
        %>
    </div>
</div>

</body>
</html>
