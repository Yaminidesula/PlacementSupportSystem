<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>JNTUGV Placement Portal</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
<style>
/* ===== GLOBAL STYLE ===== */
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
    font-family: 'Poppins', sans-serif;
}
body, html {
    height: 100%;
    width: 100%;
}

/* ===== HEADER ===== */
header {
    width: 100%;
    background: #0a192f;
    color: #64ffda;
    padding: 25px 0;
    font-size: 26px;
    font-weight: 700;
    text-align: center;
    box-shadow: 0 5px 15px rgba(0,0,0,0.3);
}

/* ===== MAIN CONTENT ===== */
main {
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    background: linear-gradient(135deg, #74ebd5, #ACB6E5); /* light blue → dark blue */
    padding: 60px 20px;
    min-height: calc(100vh - 120px); /* minus header and footer height */
    text-align: center;
}

/* Motivational paragraph */
main h1 {
    font-size: 44px;
    font-weight: 700;
    color: #0a192f;
    margin-bottom: 20px;
}
main p {
    font-size: 18px;
    color: #0a192f;
    margin-bottom: 50px;
    max-width: 850px;
    line-height: 1.6;
}

/* Buttons Row */
.button-row {
    display: flex;
    gap: 25px;
    flex-wrap: wrap;
    justify-content: center;
}
.button-row a {
    background: linear-gradient(90deg, #0a192f, #064663);
    color: #64ffda;
    padding: 18px 28px;
    border-radius: 12px;
    text-decoration: none;
    font-size: 18px;
    font-weight: 600;
    display: flex;
    align-items: center;
    gap: 10px;
    transition: all 0.3s ease;
    box-shadow: 0 6px 15px rgba(0,0,0,0.2);
}
.button-row a:hover {
    background: linear-gradient(90deg, #064663, #0a192f);
    transform: translateY(-3px) scale(1.05);
    box-shadow: 0 8px 25px rgba(0,0,0,0.3);
}

/* ===== FOOTER ===== */
footer {
    width: 100%;
    background: #0a192f;
    color: #64ffda;
    text-align: center;
    padding: 18px 0;
    font-size: 14px;
    box-shadow: 0 -5px 15px rgba(0,0,0,0.3);
}

/* ===== RESPONSIVE ===== */
@media (max-width: 1024px) {
    main h1 { font-size: 38px; }
    main p { font-size: 16px; }
}
@media (max-width: 768px) {
    main h1 { font-size: 32px; }
    main p { font-size: 15px; }
    .button-row a { font-size: 16px; padding: 14px 22px; }
}
@media (max-width: 480px) {
    main h1 { font-size: 28px; }
    main p { font-size: 14px; }
    .button-row { flex-direction: column; gap: 15px; }
    .button-row a { width: 100%; justify-content: center; }
}
</style>
</head>
<body>

<header>
    JNTUGV Placement Portal
</header>

<main>
    <h1>Welcome to JNTUGV Placement Portal</h1>
    <p>Empowering students to achieve their career goals. Explore placement opportunities, update your profile, and stay informed about the latest drives and guidance. Build your future with confidence and professionalism.</p>

    <div class="button-row">
        <a href="register.jsp">📝 Student / Admin Registration</a>
        <a href="login.jsp">👨‍🎓 Student Login</a>
        <a href="adminLogin.jsp">⚙️ Admin Login</a>
    </div>
</main>

<footer>
    © 2025 JNTUGV University - Placement Management System
</footer>

</body>
</html>
