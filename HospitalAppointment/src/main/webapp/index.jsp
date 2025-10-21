<%@ page import="com.org.dto.User" %>
<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    session.removeAttribute("fail");
    User user = (User) session.getAttribute("userObj");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>LifeCare - Home</title>
    <link rel="stylesheet" href="style.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300&display=swap" rel="stylesheet">
    <style>
        .doctor-card {
            border: 1px solid #ccc;
            padding: 10px;
            border-radius: 8px;
            text-align: center;
            width: 250px;
            background-color: #f4f4f4;
        }
        .img-box img {
            width: 100%;
            height: 200px;
            object-fit: cover;
            border-radius: 8px;
        }
        .teams {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 20px;
            margin: 30px;
        }
        .doc-info p {
            margin: 10px 0;
        }
        .doctor-actions form {
            display: inline-block;
            margin: 5px;
        }
    </style>
</head>
<body>

<div class="container">
    <nav>
        <div class="logo">
            <img src="./Image/HSL.png" alt="Logo" class="imglogo">
            <h1>LifeCare</h1>
        </div>
        <ul>
            <li><a href="#">Home</a></li>
            <li><a href="#doctor">Doctor's</a></li>
            <li><a href="#speciality">Speciality's</a></li>
            <li><a href="#patient">Patient Reviews</a></li>
            <li><a href="appointment.jsp">Appointment</a></li>
            <% if (user == null) { %>
                <li><a href="login.jsp" class="login">Login</a></li>
            <% } else { %>
                <li>
                    <form action="logout" method="post" style="display:inline;">
                        <button type="submit" style="background-color: red; color: white; border: none; padding: 6px 12px; border-radius: 5px;">Logout</button>
                    </form>
                </li>
            <% } %>
        </ul>
    </nav>

    <div class="main">
        <div class="mainText">
            <h1>The Hospital that <br> Cares for You</h1>
            <h3>Best Team</h3>
            <button>Show more</button>
        </div>
        <img src="./Image/mains.png" alt="Main Image">
    </div>

    <!-- Doctor Section -->
    <div id="doctor">
        <div class="head">
            <h1>Our Doctor's</h1>
        </div>
        <div class="teams">

            <!-- Static Doctors -->
            <div class="doctor-card">
                <div class="img-box">
                    <img src="./Image/dt1.jpg" alt="Dr. Samira Hadid">
                </div>
                <div class="doc-info">
                    <p><strong>Dr. Samira Hadid</strong></p>
                    <p>SENIOR CONSULTANT & DIRECTOR ORTHOPAEDICS</p>
                </div>
            </div>
            <div class="doctor-card">
                <div class="img-box">
                    <img src="./Image/dt2.jpg" alt="Dr. Isabel Mercado">
                </div>
                <div class="doc-info">
                    <p><strong>Dr. Isabel Mercado</strong></p>
                    <p>SENIOR CONSULTANT CARDIOLOGIST</p>
                </div>
            </div>
            <div class="doctor-card">
                <div class="img-box">
                    <img src="./Image/dt3.jpg" alt="Dr. Sandeep Singh">
                </div>
                <div class="doc-info">
                    <p><strong>Dr. Sandeep Singh</strong></p>
                    <p>Consultant OPHTHALMOLOGY SURGEON</p>
                </div>
            </div>

            <!-- Dynamic Doctors -->
            <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital", "root", "tAPASWINI");
                    Statement stmt = conn.createStatement();
                    ResultSet rs = stmt.executeQuery("SELECT * FROM doctor");

                    while (rs.next()) {
                        int id = rs.getInt("id");
                        String name = rs.getString("name");
                        String specialty = rs.getString("speciality");
                %>
                <div class="doctor-card">
                    <div class="img-box">
                        <img src="./Image/dt3.jpg" alt="<%= name %>">
                    </div>
                    <div class="doc-info">
                        <p><strong><%= name %></strong></p>
                        <p><%= specialty %></p>
                    </div>
                    <div class="doctor-actions">
                        <form action="deleteDoctor" method="get">
                            <input type="hidden" name="id" value="<%= id %>">
                            <button type="submit">Delete</button>
                        </form>
                        <form action="updateDoctor.jsp" method="get">
                            <input type="hidden" name="id" value="<%= id %>">
                            <input type="hidden" name="name" value="<%= name %>">
                            <input type="hidden" name="specialty" value="<%= specialty %>">
                            <button type="submit">Edit</button>
                        </form>
                    </div>
                </div>
            <%
                    }
                    conn.close();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            %>
        </div>
    </div>

    <!-- Speciality Section -->
    <div id="speciality">
        <div class="head">
            <h1>Our Speciality's</h1>
        </div>
        <div class="speciality">
            <div class="spCard">
                <img src="https://content-files.understand.com/4d04cb3c-93c0-4033-af52-316f67bf8e26.jpg" alt="">
                <p>Shoulder Surgery</p>
                <p>Common injuries include burns, fractures, nerve damage, and more.</p>
            </div>
            <div class="spCard">
                <img src="https://rubyhall.com/img/bg/spineSurgeryBg.jpg" alt=""/>
                <p>Spine Surgery</p>
                <p>Back surgery may be needed for severe conditions when therapy fails.</p>
            </div>
            <div class="spCard">
                <img src="./Image/s3.png" alt="">
                <p>Knee Surgery</p>
                <p>Knee pain should be assessed by a medical professional.</p>
            </div>
        </div>
    </div>

    <!-- Patient Reviews -->
    <div id="patient">
        <div class="head">
            <h1>Patient Reviews</h1>
        </div>
        <div class="reviews">
            <div class="patientReview">
                <img src="./Image/p1.png" alt=""> <img src="./Image/p2.png" alt="">
            </div>
            <div class="patientReview">
                <img src="./Image/p3.jpg" alt=""> <img src="./Image/p4.jpg" alt="">
            </div>
            <div class="patientReview">
                <img src="./Image/p5.jpg" alt=""> <img src="./Image/p6.jpg" alt="">
            </div>
        </div>
    </div>

    <!-- Footer -->
    <div class="footer">
        <div class="text">
            <h3>About Us</h3>
            <p>24 Hours</p>
            <p>Top Doctors</p>
            <p>Best Care</p>
            <p>Patient Support</p>
        </div>
        <div class="text">
            <h3>Specialities</h3>
            <p>Knee Surgery</p>
            <p>Spine Surgery</p>
            <p>Leg Surgery</p>
            <p>Tendon Surgery</p>
        </div>
        <div class="text">
            <h3>Best Teams</h3>
            <p>Doctors</p>
            <p>Nurses</p>
            <p>Staff</p>
            <p>Hospital Management</p>
        </div>
        <div class="text">
            <h3>Address</h3>
            <p>Near MG Road</p>
            <p>Galaxy Care</p>
            <p>333-09093</p>
            <p>09-883-090</p>
        </div>
    </div>
</div>

</body>
</html>
