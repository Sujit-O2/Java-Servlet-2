package com.org.database;


import java.io.IOException;
import java.sql.*;
import java.util.*;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/FetchAppointments")
public class FetchAppointments extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userObj") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        com.org.dto.User user = (com.org.dto.User) session.getAttribute("userObj");
        String email = user.getEmail();
        String role = user.getRole(); // Ensure your User class has getRole()

        List<Map<String, String>> appointments = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital-management", "root", "root");

            PreparedStatement ps;

            if ("admin".equalsIgnoreCase(role)) {
                ps = conn.prepareStatement("SELECT * FROM appointment");
            } else {
                ps = conn.prepareStatement("SELECT * FROM appointment WHERE email = ?");
                ps.setString(1, email);
            }

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, String> appt = new HashMap<>();
                appt.put("name", rs.getString("name"));
                appt.put("email", rs.getString("email"));
                appt.put("doctor_name", rs.getString("doctor_name"));
                appt.put("date", rs.getString("date"));
                appt.put("time", rs.getString("time"));
                appt.put("reason", rs.getString("reason"));
                appointments.add(appt);
            }

            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("appointments", appointments);
        request.setAttribute("role", role);
        RequestDispatcher rd = request.getRequestDispatcher("appointment-details.jsp");
        rd.forward(request, response);
    }
}
