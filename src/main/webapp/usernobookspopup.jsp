<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>NO active Books</title>
<link href="styles/bookpopupstyle.css" rel="stylesheet">
</head>
<body>
<%int userid=Integer.parseInt(request.getParameter("id")); %>
<div class="popup">
    <button class="close-button" onclick="window.location.href='http://localhost:8080/LibraryManagementSystem/user.jsp?id=<%= userid %>'">&times;</button>
    <h4>No Borrowed Books</h4>
</div>
</body>
</html>