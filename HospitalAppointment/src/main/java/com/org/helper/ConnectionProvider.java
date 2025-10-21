package com.org.helper;

import java.sql.Connection;
import java.sql.DriverManager;

public class ConnectionProvider {

    private static Connection con;

    public static Connection getConnection() {
        try {
            if (con == null || con.isClosed()) {
                Class.forName("com.mysql.cj.jdbc.Driver"); // MySQL 8.x driver
                con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/hospital-management", // Replace `hospital` with your DB name
                    "root", // your MySQL username
                    "root" // your MySQL password
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return con;
    }
}
