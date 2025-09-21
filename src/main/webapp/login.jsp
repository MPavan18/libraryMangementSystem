<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
 <meta charset="UTF-8">
    <title>Library Management System - Login</title>
    <link rel="stylesheet" href="styles/loginstyle.css">
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
    <div class=" container">
        <h2 class="head2">Login to Your Account</h2>
        <form action="http://localhost:8080/LibraryManagementSystem/login" method="post" class="login-form">
            <div class="form-group">
                <label for="usermail">Email:</label>
                <input type="email" id="usermail" name="usermail" placeholder="Enter your email" required>
            </div>
            <div class="form-group">
                <label for="password">Password:</label>
                <input type="password" id="password" name="password" placeholder="Enter your password" required>
            </div>
            <%String ch=(String)request.getAttribute("check");
            if(ch!=null){%>
            <p style="color:red;">Invalid credentials</p>
            <%} %>
            <button type="submit" class="login-btn">Login</button>
        </form>
        <p class="register-link">Don't have an account? <a href="http://localhost:8080/LibraryManagementSystem/register.jsp">Register here</a></p>
    </div>
</body>
</html>