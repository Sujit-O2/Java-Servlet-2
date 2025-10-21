package com.org.doctor;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/updateDoctor")
public class UpdateDoctor extends HttpServlet {
   protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
       // Get the form data from the request
        String idStr = request.getParameter("id");
        String experienceStr = request.getParameter("experience");
        
        // Check if id or experience is missing
        if (idStr == null || idStr.isEmpty() || experienceStr == null || experienceStr.isEmpty()) {
           response.sendRedirect("updateDoctor.jsp?error=Missing data");
           return;
       }
        
        int id = Integer.parseInt(idStr);  // Parse ID
        int experience = Integer.parseInt(experienceStr);  // Parse experience
        
       // Other form fields
      String name = request.getParameter("name");
       String specialty = request.getParameter("speciality");
        String email = request.getParameter("email");
       String phone = request.getParameter("phone");
        boolean isUpdated = false;

       try {
            // Database connection
           Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital-management", "root", "root");

           // SQL query for updating doctor details
            String query = "UPDATE doctor1 SET name = ?, speciality = ?, experience = ?, email = ?, phone = ? WHERE id = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, name);
           ps.setString(2, specialty);
            ps.setInt(3, experience);
            ps.setString(4, email);
            ps.setString(5, phone);
           ps.setInt(6, id);

           int rowsAffected = ps.executeUpdate();

            // If update is successful
            if (rowsAffected > 0) {
                isUpdated = true;
            }

        } catch (SQLException e) {
            e.printStackTrace();
       }

      // Set session attribute to notify success or failure
      if (isUpdated) {
            request.getSession().setAttribute("message", "Doctor updated successfully.");
        } else {
            request.getSession().setAttribute("message", "Update failed.");
       }

        // Redirect back to the `index.jsp` page or another page to display results
        response.sendRedirect("index.jsp");
    }
}

