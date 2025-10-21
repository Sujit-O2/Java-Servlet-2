<%@page import="com.sun.net.httpserver.Request"%>
<%@page import="com.org.dto.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
session.removeAttribute("fail");
%>

<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<title>LifeCare - Home</title>
	<link rel="stylesheet" href="style.css">
	<style>
		body {
			font-family: 'Poppins', sans-serif;
			margin: 0;
			padding: 0;
			background-color: #f2f2f2;
		}

		.container {
			max-width: 1200px;
			margin: auto;
			padding: 0 20px;
		}

		nav {
			display: flex;
			justify-content: space-between;
			align-items: center;
			background-color: #007BFF;
			padding: 15px 20px;
			color: white;
		}

		nav .logo {
			display: flex;
			align-items: center;
		}

		.imglogo {
			height: 50px;
			margin-right: 10px;
		}

		nav ul {
			list-style: none;
			display: flex;
			gap: 15px;
		}

		nav ul li {
			display: inline;
		}

		nav ul li a {
			color: white;
			text-decoration: none;
			font-size: 1rem;
		}

		.login {
			color: white;
			background: transparent;
			border: none;
			outline: none;
			font-size: 1.25rem;
			cursor: pointer;
		}

		.main {
			display: flex;
			align-items: center;
			justify-content: space-between;
			padding: 50px 0;
		}

		.main img {
			height: 300px;
		}

		.head h1 {
			text-align: center;
			font-size: 2.5rem;
			margin-bottom: 30px;
		}

		/* Doctor Section */
		.teams {
			display: flex;
			justify-content: center;
			gap: 30px;
			flex-wrap: wrap;
			margin-bottom: 50px;
		}

		.doctor-card {
			width: 250px;
			background-color: #ffffff;
			border-radius: 10px;
			overflow: hidden;
			box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
			text-align: center;
			padding: 15px;
		}

		.img-box {
			width: 100%;
			height: 250px;
			overflow: hidden;
			border-radius: 8px;
		}

		.img-box img {
			width: 100%;
			height: 100%;
			object-fit: cover;
			border-radius: 8px;
		}

		.doc-info {
			margin-top: 15px;
		}

		.doc-info p {
			margin: 5px 0;
			font-size: 0.95rem;
			color: #333;
		}

		.doc-info strong {
			font-size: 1.1rem;
			color: #000;
		}

		/* Speciality Cards */
		.speciality {
			display: flex;
			justify-content: center;
			flex-wrap: wrap;
			gap: 30px;
			margin-bottom: 50px;
		}

		.spCard {
			width: 300px;
			background-color: #fff;
			padding: 15px;
			box-shadow: 0 4px 8px rgba(0,0,0,0.1);
			border-radius: 10px;
			text-align: center;
		}

		.spCard img {
			width: 100%;
			height: 200px;
			object-fit: cover;
			border-radius: 8px;
		}

		/* Patient Reviews */
		.reviews {
			display: flex;
			justify-content: center;
			flex-wrap: wrap;
			gap: 30px;
			margin-bottom: 50px;
		}

		.patientReview img {
			width: 200px;
			height: 150px;
			object-fit: cover;
			border-radius: 10px;
			margin: 10px;
		}

		/* Footer */
		.footer {
			display: flex;
			justify-content: space-around;
			flex-wrap: wrap;
			background-color: #222;
			color: white;
			padding: 40px 20px;
			margin-top: 50px;
		}

		.footer .text {
			width: 200px;
			margin: 10px 0;
		}

		.footer .text h3 {
			margin-bottom: 10px;
		}

		.footer .text p {
			margin: 5px 0;
			font-size: 0.9rem;
		}
	</style>
	<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300&display=swap" rel="stylesheet">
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
				<li><a href="login.jsp" class="login">Login</a></li>
			</ul>
		</nav>
        <nav><h1>Welcome <%  %></h1></nav>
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
						<p>SENIOR CONSULTANT ORTHOPEDICS</p>
					</div>
				</div>
				<div class="doctor-card">
					<div class="img-box">
						<img src="./Image/dt3.jpg" alt="Dr. Sandeep Singh">
					</div>
					<div class="doc-info">
						<p><strong>Dr. Sandeep Singh</strong></p>
						<p>Consultant Orthopedic Surgeon</p>
					</div>
				</div>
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
					<img src="https://rubyhall.com/img/bg/spineSurgeryBg.jpg" alt="">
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
