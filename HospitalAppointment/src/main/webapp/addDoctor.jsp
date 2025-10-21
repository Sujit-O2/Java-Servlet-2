<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add New Doctor</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-color: #f2f2f2;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }
    .form-container {
        background-color: #fff;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0px 0px 15px rgba(0,0,0,0.1);
        width: 350px;
    }
    h2 {
        text-align: center;
        margin-bottom: 20px;
        color: #333;
    }
    label {
        display: block;
        margin-bottom: 5px;
        font-weight: bold;
    }
    input[type="text"],
    input[type="number"],
    input[type="email"] {
        width: 100%;
        padding: 8px;
        margin-bottom: 15px;
        border: 1px solid #ccc;
        border-radius: 5px;
        font-size: 14px;
    }
    button {
        width: 100%;
        background-color: #4CAF50;
        color: white;
        padding: 10px;
        border: none;
        border-radius: 5px;
        font-size: 16px;
        cursor: pointer;
    }
    button:hover {
        background-color: #45a049;
    }
    .message {
        text-align: center;
        margin-top: 10px;
        font-weight: bold;
    }
    .success {
        color: green;
    }
    .error {
        color: red;
    }
</style>
</head>
<body>

<div class="form-container">
    <h2>Add New Doctor</h2>
    <form action="addDoctor" method="post">
        <label for="name">Name:</label>
        <input type="text" name="name" required>

        <label for="speciality">Speciality:</label>
        <input type="text" name="speciality" required>

        <label for="experience">Experience (years):</label>
        <input type="number" name="experience" required>

        <label for="email">Email:</label>
        <input type="email" name="email" required>

        <label for="phone">Phone:</label>
        <input type="text" name="phone" required>

        <button type="submit">Add</button>
    </form>

    <% if (request.getParameter("success") != null) { %>
        <p class="message success">Doctor added!</p>
    <% } else if (request.getParameter("error") != null) { %>
        <p class="message error">Failed to add doctor.</p>
    <% } %>
</div>

</body>
</html>
