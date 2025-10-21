package com.org.login;

import java.io.IOException;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.*;

import com.org.dao.UserDao;
import com.org.dto.User;

@WebServlet("/login")
public class Login extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String name =req.getParameter("firstName")+ " "+req.getParameter("lastname");
        UserDao dao = new UserDao();
        User user = dao.loginUser(email, password);

        HttpSession session = req.getSession();

        if (user != null) {
            session.setAttribute("userpassword", user.getPassword());
            session.setAttribute("userObj", user);
            session.setAttribute("userr", name);
            session.removeAttribute("fail"); // Remove fail attribute if login is successful
            resp.sendRedirect("index.jsp");
        } else {
            session.setAttribute("fail", "Invalid Credentials");
            resp.sendRedirect("login.jsp");
        }
    }
}

