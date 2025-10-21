<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="style1.css">
<style type="text/css">
.center {
	color: red;
	margin-left: 5.5rem;
}

.login-box {
	height: 300px;
}
</style>
</head>
<body>
<body>
	<div class="login-box">
		<h1>Login</h1>
		<form action="login" method="post">

			<%
			String fail = (String) session.getAttribute("fail");
			if (fail != null) {
			%>
			<span class="center"><%=fail%></span>
			<%
			session.removeAttribute("fail"); // Remove it so it doesn't persist
			}
			%>



			<label>Email</label> <input type="email" name="email"
				placeholder="Email"> <label>Password</label> <input
				type="password" name="password" placeholder="Password">
			<pre></pre>
			<input type="submit" value="Submit"
				style="background-color: rgb(5, 85, 61); color: white">
		</form>
	</div>
	<p class="para">
		Not Have an account? <a href="signup.jsp">Sign Up Here</a>
	</p>

</body>
</body>
</html>