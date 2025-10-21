<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login</title>
    <link rel="stylesheet" href="style1.css?v=3">
</head>
<body>
    <div class="form-container">
        <h1>Login</h1>

        <div class="message-container">
            <%
                String fail = (String) session.getAttribute("fail");
                String logoutMsg = (String) session.getAttribute("logoutMsg");

                if (fail != null) {
            %>
                <p class="message fail"><%= fail %></p>
                <% session.removeAttribute("fail"); %>
            <%
                } else if (logoutMsg != null) {
            %>
                <p class="message logout"><%= logoutMsg %></p>
                <% session.removeAttribute("logoutMsg"); %>
            <%
                } else {
            %>
                <p class="message placeholder">&nbsp;</p>
            <%
                }
            %>
        </div>

        <form action="login" method="post">
            <label>Email</label>
            <input type="email" name="email" placeholder="Email" required>

            <label>Password</label>
            <input type="password" name="password" placeholder="Password" required>

            <button type="submit" class="submit-btn">Login</button>
        </form>

        <p class="para">Don't have an account? <a href="signup.jsp">Sign Up Here</a></p>
    </div>
</body>
</html>
