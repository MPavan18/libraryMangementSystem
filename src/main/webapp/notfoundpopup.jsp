<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Not found</title>
<link href="styles/bookpopupstyle.css" rel="stylesheet">
</head>
<body>
<div class="popup">
    <button class="close-button" onclick="window.location.href='http://localhost:8080/LibraryManagementSystem/ManageBooks?role=admin'">&times;</button>
    <h4 style="color:#e60000">Book Id not found</h4>
    <a href="http://localhost:8080/LibraryManagementSystem/ManageBooks?role=admin" class="button">Home</a>
</div>

</body>
</html>