<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.Map" %>
<%
    Map<String, String> appointment = (Map<String, String>) request.getAttribute("appointment");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Appointment Confirmed</title>
    <style>
        body {
            font-family: Arial, sans-serif;
        }
        table {
            margin: 30px auto;
            border-collapse: collapse;
            width: 50%;
        }
        th, td {
            padding: 10px;
            border: 1px solid #333;
            text-align: left;
        }
        th {
            background-color: #007BFF;
            color: white;
        }
        h2 {
            text-align: center;
            margin-top: 40px;
        }
    </style>
</head>
<body>
    <h2>Your Appointment Details</h2>
    <table>
        <tr>
            <th>Name</th>
            <td><%= appointment.get("name") %></td>
        </tr>
        <tr>
            <th>Email</th>
            <td><%= appointment.get("email") %></td>
        </tr>
        <tr>
            <th>Date</th>
            <td><%= appointment.get("date") %></td>
        </tr>
        <tr>
            <th>Time</th>
            <td><%= appointment.get("time") %></td>
        </tr>
        <tr>
            <th>Reason</th>
            <td><%= appointment.get("reason") %></td>
        </tr>
    </table>
</body>
</html>
