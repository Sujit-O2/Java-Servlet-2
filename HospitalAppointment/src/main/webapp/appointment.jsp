<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Book Appointment</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link rel="stylesheet" href="appointment.css">
</head>

<body>
    <div class="container" id="booking-container">
        <h1>Book Your Appointment</h1>
        <form action="storeAppointment" id="appointment-form" method="post">
            <div class="form-group">
                <label for="name">Name:</label> 
                <input type="text" id="name" name="name" required>
            </div>
            <div class="form-group">
                <label for="email">Email:</label> 
                <input type="email" id="email" name="email" required>
            </div>
            <div class="form-group">
                <label for="reason">Reason:</label> 
                <input type="text" id="reason" name="reason" required>
            </div>
            <div class="form-group">
                <label for="date">Date:</label> 
                <input type="date" id="date" name="date" required>
            </div>
            <div class="form-group">
                <label for="time">Time:</label> 
                <input type="time" id="time" name="time" required>
            </div>
            <div class="form-group">
                <label for="doctor_name">Doctor:</label> 
                <select id="doctor_name" name="doctor_name" required>
                    <option value="Dr.Samira Hadid">Dr.Samira Hadid</option>
                    <option value="Dr.Isabel Mercado">Dr.Isabel Mercado</option>
                    <option value="Dr.Sandeep Singh">Dr.Sandeep Singh</option>
                    
                </select>
            </div>
            <button type="submit">Book Appointment</button>
        </form>
        <div id="message-container"> </div>
    </div>
</body>
</html> 