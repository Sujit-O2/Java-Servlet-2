package com.org.database;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.util.HashMap;
import java.util.Map;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/storeAppointment")
public class StoreAppointment extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get form data
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String date = request.getParameter("date");
        String time = request.getParameter("time");
        String reason = request.getParameter("reason");

        // JDBC details
        String url = "jdbc:mysql://localhost:3306/hospital_management"; 
        String username = "root";
        String password = "tAPASWINI"; 

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conn = DriverManager.getConnection(url, username, password);

            String sql = "INSERT INTO appointment (name, email, date, time, reason) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, date);
            ps.setString(4, time);
            ps.setString(5, reason);

            int row = ps.executeUpdate();

            if (row > 0) {
                // Create a map to store the details
                Map<String, String> appointmentDetails = new HashMap<>();
                appointmentDetails.put("name", name);
                appointmentDetails.put("email", email);
                appointmentDetails.put("date", date);
                appointmentDetails.put("time", time);
                appointmentDetails.put("reason", reason);

                // Set map in request scope
                request.setAttribute("appointment", appointmentDetails);

                // Forward to JSP to show in table
                RequestDispatcher rd = request.getRequestDispatcher("appointmentSuccess.jsp");
                rd.forward(request, response);
            } else {
                response.getWriter().write("Failed to book appointment.");
            }

            ps.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("{\"status\":\"error\",\"message\":\"Error: " + e.getMessage() + "\"}");
        }
    }
}

