<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Upload Resume | Placement Support System</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
<style>
body {
    font-family: 'Poppins', sans-serif;
    background: #0a192f;
    color: #e6f1ff;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    margin: 0;
}

.upload-container {
    background: rgba(255,255,255,0.05);
    padding: 40px 50px;
    border-radius: 15px;
    box-shadow: 0 0 25px rgba(100,255,218,0.2);
    border: 2px solid rgba(100,255,218,0.3);
    text-align: center;
}

h1 {
    color: #64ffda;
    margin-bottom: 20px;
    text-shadow: 0 0 10px rgba(100,255,218,0.8);
}

input[type="file"] {
    background: rgba(255,255,255,0.1);
    border: none;
    padding: 10px;
    border-radius: 6px;
    width: 100%;
    color: #e6f1ff;
    margin-bottom: 15px;
}

input[type="submit"] {
    background: linear-gradient(120deg, #64ffda, #1e90ff);
    color: #0a192f;
    border: none;
    padding: 10px 20px;
    font-size: 16px;
    font-weight: 600;
    border-radius: 8px;
    cursor: pointer;
    transition: 0.3s;
}

input[type="submit"]:hover {
    background: #64ffda;
    color: #0a192f;
}

.message {
    margin-top: 20px;
    font-weight: 600;
}
</style>
</head>
<body>

<div class="upload-container">
    <h1>Upload Your Resume</h1>
    <form action="${pageContext.request.contextPath}/UploadResumeServlet" method="post" enctype="multipart/form-data">
        <input type="file" name="resume" accept=".pdf" required><br>
        <input type="hidden" name="studentName" value="<%= session.getAttribute("studentName") %>">
        <input type="submit" value="Upload Resume">
    </form>

    <div class="message">
        <%= request.getParameter("message") != null ? request.getParameter("message") : "" %>
    </div>
</div>

</body>
</html>
