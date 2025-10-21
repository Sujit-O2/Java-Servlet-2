package com.org.dto;

public class Doctor {
    private int id;
    private String name;
    private String speciality;
    private int experience;
    private String email;
    private String phone;
	
    public Doctor(int id, String name, String speciality, int experience, String email, String phone) {
        super();
        this.id = id;
        this.name = name;
        this.speciality = speciality;
        this.experience = experience;
        this.email = email;
        this.phone = phone;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getSpeciality() {
        return speciality;
    }

    public void setSpeciality(String speciality) {
        this.speciality = speciality;
    }

    public int getExperience() {
        return experience;
    }

    public void setExperience(int experience) {
        this.experience = experience;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }
}
