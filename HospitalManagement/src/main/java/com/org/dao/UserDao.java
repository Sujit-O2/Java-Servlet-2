package com.org.dao;


import java.sql.Connection;

import java.sql.DriverManager;

import java.sql.ResultSet;

import java.sql.Statement;



import com.org.dto.User;

public class UserDao {
public User loginUser(String email, String password) {

	   try {
//			Load and register the driver
			Class.forName("com.mysql.cj.jdbc.Driver");
//			establish connection
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital_management","root","tAPASWINI");
//			create platform
			Statement st = con.createStatement();
//			execute the query
			
			ResultSet rst = st.executeQuery("SELECT * FROM signup WHERE email='"+email+"' AND password='"+password+"'");
			if(rst.next()) {
				User user = new User(email, password);
				user.setEmail(rst.getString("email"));
				user.setPassword(rst.getString("password"));
				return user;
			}
			
//			close connection
			con.close();
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	return null;

}

}
