package com.org.login;



import java.io.IOException;

import com.org.dao.UserDao;
import com.org.dto.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class Login extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        UserDao dao = new UserDao();
        User user = dao.loginUser(email, password); // Ensure this includes the user's role

        HttpSession session = req.getSession();

        if (user != null) {
            session.setAttribute("userObj", user);
            session.setAttribute("userEmail", user.getEmail());
            session.setAttribute("role", user.getRole());  // ✅ Store role in session
            session.removeAttribute("fail");

            // ✅ Redirect to FetchAppointments servlet
            resp.sendRedirect("FetchAppointments");
        } else {
            session.setAttribute("fail", "Invalid email or password!");
            resp.sendRedirect("login.jsp");
        }
    }
}
