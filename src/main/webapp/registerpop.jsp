<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register</title>
<link href="styles/bookpopupstyle.css" rel="stylesheet">
</head>
<body>
<div class="popup">
    <button class="close-button" onclick="window.location.href='http://localhost:8080/LibraryManagementSystem/login.jsp'">&times;</button>
    <%String op = request.getParameter("op");
    if(op.equalsIgnoreCase("true")){ %>
        <h4>Registered successfully</h4>
    <%} else { %>
        <h4>Unable to register</h4>
    <%} %>
    <a href="http://localhost:8080/LibraryManagementSystem/login.jsp" class="button">login</a>
</div>

</body>
</html>