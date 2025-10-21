<%@ page import="java.util.*" %>

<%
    Map<String, String> appointment = (Map<String, String>) request.getAttribute("appointment");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Appointment Success</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 30px; background-color: #f7f7f7; }
        h2 { text-align: center; color: #2c3e50; margin-bottom: 30px; }
        table { width: 100%; border-collapse: collapse; background-color: white; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        th, td { padding: 12px; border: 1px solid #ddd; text-align: left; }
        th { background-color: #3498db; color: white; }
    </style>
</head>
<body>

<h2>Your Appointment Details</h2>

<% if (appointment != null) { %>
    <table>
        <tr>
            <th>Name</th>
            <th>Email</th>
            <th>Doctor</th>
            <th>Date</th>
            <th>Time</th>
            <th>Reason</th>
        </tr>
        <tr>
            <td><%= appointment.get("name") %></td>
            <td><%= appointment.get("email") %></td>
            <td><%= appointment.get("doctor_name") %></td>
            <td><%= appointment.get("date") %></td>
            <td><%= appointment.get("time") %></td>
            <td><%= appointment.get("reason") %></td>
        </tr>
    </table>
<% } %>

</body>
</html>
