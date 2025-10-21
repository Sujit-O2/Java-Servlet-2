package com.org.signup;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/signup")
public class Signup extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String firstname = req.getParameter("firstname");
		String lastname = req.getParameter("lastname");
		String email = req.getParameter("email");
		String password = req.getParameter("password");
		String confirmpassword = req.getParameter("confirmpassword");

		// Get role from form (optional: default to 'user' if empty)
		String role = req.getParameter("role");
		if (role == null || role.isEmpty()) {
			role = "user";
		}

		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection(
					"jdbc:mysql://localhost:3306/hospital-management", "root", "root");

			PreparedStatement pst = con.prepareStatement(
				"INSERT INTO signup (firstname, lastname, email, password, confirmpassword, role) VALUES (?, ?, ?, ?, ?, ?)");

			pst.setString(1, firstname);
			pst.setString(2, lastname);
			pst.setString(3, email);
			pst.setString(4, password);
			pst.setString(5, confirmpassword);
			pst.setString(6, role);

			pst.executeUpdate();
			con.close();

			// Redirect to login after successful signup
			resp.sendRedirect("login.jsp");

		} catch (Exception e) {
			e.printStackTrace();
			resp.getWriter().println("Error occurred: " + e.getMessage());
		}
	}
}
