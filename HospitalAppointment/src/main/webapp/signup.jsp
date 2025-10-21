<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sign Up</title>
    <link rel="stylesheet" href="style1.css?v=3">
</head>
<body>
    <div class="center-wrapper">
        <div class="form-container">
            <h1>Sign Up</h1>

            <div class="message-container">
                <%
                    String error = (String) session.getAttribute("error");
                    String success = (String) session.getAttribute("success");

                    if (error != null) {
                %>
                    <p class="message fail"><%= error %></p>
                    <% session.removeAttribute("error"); %>
                <%
                    } else if (success != null) {
                %>
                    <p class="message logout"><%= success %></p>
                    <% session.removeAttribute("success"); %>
                <%
                    } else {
                %>
                    <p class="message placeholder">&nbsp;</p>
                <%
                    }
                %>
            </div>

            <form action="signup" method="post">
                <label>First Name</label>
                <input type="text" name="firstname" placeholder="First Name" required>

                <label>Last Name</label>
                <input type="text" name="lastname" placeholder="Last Name" required>

                <label>Email</label>
                <input type="email" name="email" placeholder="Email" required>

                <label>Password</label>
                <input type="password" name="password" placeholder="Password" required>

                <label>Confirm Password</label>
                <input type="password" name="confirmpassword" placeholder="Confirm Password" required>

                <label>Role</label>
                <select name="role" required>
                    <option value="" disabled selected>Select Role</option>
                    <option value="user">User</option>
                    <option value="admin">Admin</option>
                </select>

                <button type="submit" class="submit-btn">Sign Up</button>
            </form>

            <p class="para">Already have an account? <a href="login.jsp">Login Here</a></p>
        </div>
    </div>
</body>
</html>
