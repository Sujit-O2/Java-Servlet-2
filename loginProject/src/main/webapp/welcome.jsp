<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<% if( session.getAttribute("name")==null){
	response.sendRedirect("login.jsp");
	}%>
	
	Welcome : ${name}
	
   <a href="website.jsp"> website</a>
   
<form action="Logout">
<input type="submit" value="Logout">	
	</form>
</body>
</html>