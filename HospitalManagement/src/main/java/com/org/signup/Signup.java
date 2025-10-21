package com.org.signup;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.*;


@WebServlet("/signup")
public class Signup extends HttpServlet {
@Override
protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	String firstname = req.getParameter("firstname");
	String lastname = req.getParameter("lastname");
	String email = req.getParameter("email");
	String password = req.getParameter("password");
	String confirmpassword = req.getParameter("confirmpassword");
	
	try {
		Class.forName("com.mysql.cj.jdbc.Driver");
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_management", "root", "tAPASWINI");
		PreparedStatement pst = con
				.prepareStatement("INSERT INTO signup (firstname, lastname, email, password, confirmpassword) VALUES (?, ?, ?, ?, ?)");

		pst.setString(1, firstname);
		pst.setString(2, lastname);
		pst.setString(3, email);
		pst.setString(4, password);
		pst.setString(5, confirmpassword);
		
		pst.executeUpdate();
		 
		
		con.close();
	} catch (Exception e) {
		e.printStackTrace();
	}
}
}
