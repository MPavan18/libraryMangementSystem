<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register Panel</title>
<link rel="stylesheet" href="styles/registerstyle.css">
</head>
<body>

<div class="popup">
    <button class="close-button" onclick="window.location.href='http://localhost:8080/LibraryManagementSystem/login.jsp'">&times;</button>
    <h2>User Registration</h2>
    <form action="http://localhost:8080/LibraryManagementSystem/register" method="post">
        <div class="form-group">
            <label for="name">Name</label>
            <input type="text" id="name" name="name" required>
        </div>
        <div class="form-group">
            <label for="usermail">Email</label>
            <input type="email" id="usermail" name="usermail" required>
        </div>
        <div class="form-group">
            <label for="password">Password</label>
            <input type="password" id="password" name="password" required>
        </div>
        <div class="formiasco-group">
            <label for="age">Age</label>
            <input type="number" id="age" name="age" min="1" required>
        </div><br>
        <%String ex=(String)request.getAttribute("ex");
            if(ex!=null){%>
            <p style="color:red;">user already exist</p>
            <%} %>
        <input type="submit" value="Register" class="submit-button">
    </form>
</div>

</body>
</html>