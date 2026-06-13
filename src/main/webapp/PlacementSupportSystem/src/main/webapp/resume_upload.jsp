<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Upload Resume | Placement Portal</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
<style>
body {
  font-family: 'Poppins', sans-serif;
  background: #0a192f;
  color: #e6f1ff;
  padding: 40px;
  text-align: center;
}
form {
  background: rgba(255,255,255,0.05);
  padding: 30px;
  border-radius: 12px;
  display: inline-block;
}
input[type=file] {
  margin: 10px 0;
  color: #64ffda;
}
button {
  background: #64ffda;
  border: none;
  color: #0a192f;
  padding: 10px 20px;
  border-radius: 6px;
  font-weight: 600;
  cursor: pointer;
}
button:hover {
  background: #52e0c4;
}
</style>
</head>
<body>
<h2>Upload Your Resume</h2>
<form action="${pageContext.request.contextPath}/ResumeUploadServlet" method="post" enctype="multipart/form-data">
  <input type="file" name="resume" accept=".pdf,.doc,.docx" required><br>
  <button type="submit">Upload</button>
</form>
</body>
</html>
