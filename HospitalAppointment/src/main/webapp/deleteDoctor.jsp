<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2>Delete Doctor</h2>
<form action="deleteDoctor" method="post">
    ID: <input type="number" name="id" required><br>
    <button type="submit">Delete</button>
</form>
<% if (request.getParameter("success") != null) { %>
    <p style="color:green;">Doctor deleted!</p>
<% } else if (request.getParameter("error") != null) { %>
    <p style="color:red;">Delete failed.</p>
<% } %>

</body>
</html>