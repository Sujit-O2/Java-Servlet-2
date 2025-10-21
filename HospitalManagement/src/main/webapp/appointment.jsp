<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
<link rel="stylesheet" href="appointment.css">

</head>

<body>
	<div class="container" id="booking-container">
		<h1>Book Your Appointment</h1>
		<form action="app" id="appointment-form" method="post">
			<div class="form-group">
				<label for="name">Name:</label> <input type="text" id="name"
					name="name" required>
			</div>
			<div class="form-group">
				<label for="email">Email:</label> <input type="email" id="email"
					name="email" required>
			</div>
			

			<div class="form-group">
				<label for="reason">Reason</label> <input type="text" id="text"
					name="reason" required>
			</div>
			<div class="form-group">
				<label for="date">Date:</label> <input type="date" id="date"
					name="date" required>
			</div>
			<div class="form-group">
				<label for="time">Time:</label> <input type="time" id="time"
					name="time" required>
			</div>
			<button type="submit">Book Appointment</button>
		</form>
		<div id="message-container"> </div>
    </div>

</body>


</html>
