<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>logout page</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link href="styles/logoutstyle.css" rel="stylesheet">
</head>
<body>
<%
        // Invalidate the session
        session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
    %>
    <div class="container mt-5">
        <div class="card logout-card mx-auto">
            <div class="card-body text-center">
                <h3 class="card-title mb-3">Successfully Logged Out</h3>
                <p class="card-text">You have been logged out of the application.</p>
                <a href="http://localhost:8080/LibraryManagementSystem/login.jsp" class="btn btn-primary">Go to Login Page</a>
            </div>
        </div>
    </div>
</body>
</html>