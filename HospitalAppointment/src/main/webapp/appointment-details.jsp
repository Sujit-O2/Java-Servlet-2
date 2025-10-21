<%@ page import="java.sql.*, java.util.*" %>
<%@ page import="com.org.dto.User" %>

<%
    // Get logged-in user from session
    User user = (User) session.getAttribute("userObj");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String email = user.getEmail();
    String role = (String) session.getAttribute("role");
    List<Map<String, String>> appointments = (List<Map<String, String>>) request.getAttribute("appointments");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Your Appointments</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 30px; background-color: #f7f7f7; }
        h2 { color: #2c3e50; }
        table { width: 100%; border-collapse: collapse; background-color: white; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        th, td { padding: 12px; border: 1px solid #ddd; text-align: left; }
        th { background-color: #3498db; color: white; }
        .no-data { color: #c0392b; font-style: italic; }
    </style>
</head>
<body>
    <h2>Welcome, <%= user.getEmail() %>! Here are your appointment details:</h2>

    <% if (appointments != null && !appointments.isEmpty()) { %>
        <table>
            <tr>
                <% if ("admin".equalsIgnoreCase(role)) { %>
                    <th>Name</th>
                    <th>Email</th>
                <% } %>
                <th>Doctor</th>
                <th>Date</th>
                <th>Time</th>
                <th>Reason</th>
            </tr>
            <% for (Map<String, String> appt : appointments) { %>
                <tr>
                    <% if ("admin".equalsIgnoreCase(role)) { %>
                        <td><%= appt.get("name") %></td>
                        <td><%= appt.get("email") %></td>
                    <% } %>
                    <td><%= appt.get("doctor_name") %></td>
                    <td><%= appt.get("date") %></td>
                    <td><%= appt.get("time") %></td>
                    <td><%= appt.get("reason") %></td>
                </tr>
            <% } %>
        </table>
    <% } else { %>
        <p class="no-data">You have no appointments scheduled.</p>
    <% } %>
</body>
</html>
