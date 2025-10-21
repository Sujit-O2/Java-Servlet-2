package com.org.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.org.dto.User;

public class UserDao {
	public User loginUser(String email, String password) {
		try {

			Class.forName("com.mysql.cj.jdbc.Driver");

			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital-management", "root",
					"root");

			String sql = "SELECT * FROM signup WHERE email = ? AND password = ?";
			PreparedStatement pst = con.prepareStatement(sql);
			pst.setString(1, email);
			pst.setString(2, password);

			ResultSet rst = pst.executeQuery();

			if (rst.next()) {
				User user = new User();
				user.setEmail(rst.getString("email"));
				user.setPassword(rst.getString("password"));
				user.setRole(rst.getString("role"));
				return user;
			}

			con.close();

		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}
}
