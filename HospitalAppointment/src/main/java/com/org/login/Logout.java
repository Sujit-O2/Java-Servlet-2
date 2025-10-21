package com.org.login;

import java.io.IOException;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/logout")
public class Logout extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false); // Avoid creating new session if not exists
        if (session != null) {
            session.invalidate(); // Completely ends the session
        }

        // Optional: Show logout message on login page
        HttpSession newSession = req.getSession(true); // Create a new session to set message
        newSession.setAttribute("logoutMsg", "You have been successfully logged out.");

        resp.sendRedirect("login.jsp");
    }
}
