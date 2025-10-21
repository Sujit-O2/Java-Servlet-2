package com.org.doctor;

import com.org.dao.DoctorDao;
import com.org.dto.Doctor;
import com.org.helper.ConnectionProvider;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/addDoctor")
public class AddDoctor extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Retrieve form parameters
        String name = request.getParameter("name");
        String specialty = request.getParameter("speciality");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");

        int experience = 0;
        try {
            experience = Integer.parseInt(request.getParameter("experience"));
        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("addDoctor.jsp?error=invalidExperience");
            return;
        }

        // Create Doctor object
        Doctor doctor = new Doctor(0, name, specialty, experience, email, phone);

        try {
            DoctorDao dao = new DoctorDao(ConnectionProvider.getConnection());
            boolean success = dao.addDoctor(doctor);
            if (success) {
                response.sendRedirect("addDoctor.jsp?success=1");
            } else {
                response.sendRedirect("addDoctor.jsp?error=db");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("addDoctor.jsp?error=exception");
        }
    }
}
