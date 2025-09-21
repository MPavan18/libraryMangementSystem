<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>return book pop up</title>
<link href="styles/bookpopupstyle.css" rel="stylesheet">
</head>
<body>
<%
int userid=Integer.parseInt(request.getParameter("id"));
%>
<div class="popup">
    <button class="close-button" onclick="window.location.href='http://localhost:8080/LibraryManagementSystem/userborrowedbooks?role=user&id=<%=userid%>'">&times;</button>
    <h4>Book returned Successfully</h4>
    <a href="http://localhost:8080/LibraryManagementSystem/userborrowedbooks?role=user&id=<%=userid%>" class="button">Back</a>
</div>


</body>
</html>