<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add popup</title>
<link href="styles/bookpopupstyle.css" rel="stylesheet">
</head>
<body>
<%String h=request.getParameter("h");
if(h.equals("b")){
%>
<div class="popup">
    <button class="close-button" onclick="window.location.href='http://localhost:8080/LibraryManagementSystem/ManageBooks?role=admin'">&times;</button>
    <%String op = request.getParameter("op");
    if(op.equalsIgnoreCase("true")){ %>
        <h4>Book added successfully</h4>
    <%} else { %>
        <h4 style="color:#e60000">Unable to add the book</h4>
    <%} %>
    <a href="http://localhost:8080/LibraryManagementSystem/ManageBooks?role=admin" class="button">Home</a>
</div>
<%}else{ %>
<div class="popup">
    <button class="close-button" onclick="window.location.href='http://localhost:8080/LibraryManagementSystem/ManageUsers?role=admin'">&times;</button>
    <%String op = request.getParameter("op");
    if(op.equalsIgnoreCase("true")){ %>
        <h4>user added successfully</h4>
    <%} else { %>
        <h4 style="color:#e60000">Unable to add the user</h4>
    <%} %>
    <a href="http://localhost:8080/LibraryManagementSystem/ManageUsers?role=admin" class="button">Home</a>
</div>
<%} %>
</body>
</html>