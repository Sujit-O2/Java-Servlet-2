<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%@ page import="java.util.List" %>
<%@ page import="com.org.dao.DoctorDao" %>
<%@ page import="com.org.dto.Doctor" %>
<%@ page import="com.org.helper.ConnectionProvider" %>

<html>
<head><title>All Doctors</title></head>
<body>
    <h2>All Registered Doctors</h2>
    <table border="1" cellpadding="10">
        <tr>
            <th>ID</th><th>Name</th><th>Specialty</th><th>Experience</th><th>Email</th><th>Phone</th>
        </tr>
        <%
            DoctorDao dao = new DoctorDao(ConnectionProvider.getConnection());
            List<Doctor> list = dao.getAllDoctors();
            for (Doctor d : list) {
        %>
        <tr>
            <td><%= d.getId() %></td>
            <td><%= d.getName() %></td>
            <td><%= d.getSpeciality() %></td>
            <td><%= d.getExperience() %></td>
            <td><%= d.getEmail() %></td>
            <td><%= d.getPhone() %></td>
        </tr>
        <% } %>
    </table>
</body>
</html>

</body>
</html>