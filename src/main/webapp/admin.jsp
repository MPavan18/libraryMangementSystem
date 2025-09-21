<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin DashBoard</title>
<meta charset="UTF-8">
    <link rel="stylesheet" href="styles/adminstyle.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>Library Management System</h1>
        </header>
        <%
            session = request.getSession(false);
            String role = request.getParameter("role");
            if (session != null  &&  role.equals("admin")) {
        %>
        <div class="dashboard">
            <h2>Welcome to the Admin</h2>
            <div class="dashboard-links">
                <a href="http://localhost:8080/LibraryManagementSystem/ManageBooks?&role=admin" class="dashboard-btn">Manage Books</a>
                <a href="http://localhost:8080/LibraryManagementSystem/ManageUsers?&role=admin" class="dashboard-btn">Manage Users</a>
                <a href="http://localhost:8080/LibraryManagementSystem/borrowHistory?role=admin" class="dashboard-btn">Borrowing History</a>
                <a href="http://localhost:8080/LibraryManagementSystem/logout.jsp" class="dashboard-btn logout">Logout</a>
            </div>
        </div>
        <%
            } else {
            	 response.sendRedirect(request.getContextPath() + "/login.jsp");
            }
        %>
    </div>
</body>
</html>