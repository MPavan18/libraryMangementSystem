<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Borrow book popup</title>
<link href="styles/bookpopupstyle.css" rel="stylesheet">
</head>
<body>
<%
int userid=Integer.parseInt(request.getParameter("id"));
%>
<div class="popup">
    <button class="close-button" onclick="window.location.href='http://localhost:8080/LibraryManagementSystem/ManageBooks?role=user&id=<%=userid %>'">&times;</button>
    <h4>Book Borrowed Successfully</h4>
    <a href="http://localhost:8080/LibraryManagementSystem/ManageBooks?role=user&id=<%=userid %>" class="button">Back</a>
</div>

</body>
</html>