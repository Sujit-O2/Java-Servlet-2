<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="style1.css">

</head>
<body>
 <div class="signup-box">
        <h1>Sign Up</h1>
        <form action="signup" method="post">
            <label>First Name</label>
            <input type="text" name="firstname" placeholder="Enter your First Name"> <br> 
            <label>Last Name</label>
            <input type="text" name="lastname" placeholder="Enter your Last Name"> <br> 
            <label>Email</label>
            <input type="email" name="email" placeholder="Email"> <br> 
            <label>Password</label>
            <input type="password"  name="password" placeholder="Password"> <br> 
            
            <label>Confirm Password</label>
            <input type="password" name="confirmpassword" placeholder="Confirm password"> <br> 
            <pre></pre>
            <input type="submit" value="Submit" style="background-color: orange;">
        </form>
        <p>By clicking the Sign Up  button,you agree to our <br><a href="#">Terms and Conditions</a> and <a href="#">Policy Privacy</a></p>
    </div>
    <p class="para">Already Have an Account ? <a href="login.jsp">Login Here</a></p>
</body>
</html>