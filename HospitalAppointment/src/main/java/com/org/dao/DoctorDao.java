package com.org.dao;

import com.org.dto.Doctor;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DoctorDao {
    private Connection con;

    public DoctorDao(Connection con) {
        this.con = con;
    }

    public boolean addDoctor(Doctor doctor) throws SQLException {
        String query = "INSERT INTO doctor1 (name, speciality, experience, email, phone) VALUES (?, ?, ?, ?, ?)";
        PreparedStatement ps = con.prepareStatement(query);
        ps.setString(1, doctor.getName());
        ps.setString(2, doctor.getSpeciality());
        ps.setInt(3, doctor.getExperience());
        ps.setString(4, doctor.getEmail());
        ps.setString(5, doctor.getPhone());
        return ps.executeUpdate() == 1;
    }

    public boolean updateDoctor(Doctor doctor) throws SQLException {
        String query = "UPDATE doctor1 SET name=?, speciality=?, experience=?, email=?, phone=? WHERE id=?";
        PreparedStatement ps = con.prepareStatement(query);
        ps.setString(1, doctor.getName());
        ps.setString(2, doctor.getSpeciality());
        ps.setInt(3, doctor.getExperience());
        ps.setString(4, doctor.getEmail());
        ps.setString(5, doctor.getPhone());
        ps.setInt(6, doctor.getId());
        return ps.executeUpdate() == 1;
    }

    public boolean deleteDoctor(int id) throws SQLException {
        String query = "DELETE FROM doctor1 WHERE id=?";
        PreparedStatement ps = con.prepareStatement(query);
        ps.setInt(1, id);
        return ps.executeUpdate() == 1;
    }
    

    public List<Doctor> getAllDoctors() throws SQLException {
        List<Doctor> list = new ArrayList<>();
        String query = "SELECT * FROM doctor1";
        Statement stmt = con.createStatement();
        ResultSet rs = stmt.executeQuery(query);

        while (rs.next()) {
            Doctor d = new Doctor(
                rs.getInt("id"),
                rs.getString("name"),
                rs.getString("speciality"),
                rs.getInt("experience"),
                rs.getString("email"),
                rs.getString("phone")
            );
            list.add(d);
        }
        return list;
    }

}
