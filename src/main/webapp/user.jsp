<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Dashboard</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="styles/userdashboard.css">
</head>
<body>
<div class="container">
        <header class="text-center mb-4">
            <h1 class="display-5">Library Management System</h1>
        </header>
        <%
            session = request.getSession(false);
            
            if (session != null ) {
            	int id = Integer.parseInt(request.getParameter("id"));
        %>
        <div class="dashboard card shadow-sm p-4">
            <h2 class="card-title text-center mb-4">Welcome to User Dashboard</h2>
            <p class="text-center mb-4">Thank you for signing in!</p>
            <div class="d-flex flex-column gap-3">
                <a href="http://localhost:8080/LibraryManagementSystem/ManageBooks?role=user&id=<%=id%>" class="btn dashboard-btn">View All Books</a>
                <a href="http://localhost:8080/LibraryManagementSystem/userborrowedbooks?role=user&id=<%=id%>" class="btn dashboard-btn">Active Borrowed Books</a>
                <a href="http://localhost:8080/LibraryManagementSystem/userhistory?role=user&id=<%=id%>" class="btn dashboard-btn">Your Borrowing History</a>
                <a href="http://localhost:8080/LibraryManagementSystem/logout.jsp" class="btn dashboard-btn logout" style="width:100px">Logout</a>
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