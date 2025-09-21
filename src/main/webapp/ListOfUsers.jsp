<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.List,com.lib.UsersPogo"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>List Of Users</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
<link rel="stylesheet" href="styles/listofusers.css">
</head>
<body>
<%
    session = request.getSession();
    if (session != null ) {
    %>
<div class="popup">
    <button class="close-button" onclick="window.location.href='http://localhost:8080/LibraryManagementSystem/admin.jsp?&role=admin'">&times;</button>
    
    <h2 class="text-center mb-4">List of Users in the Library</h2>
    <div class="table-responsive">
        <table class="table table-striped table-bordered table-hover">
            <thead class="table-dark">
                <tr>
                    <th>User ID</th>
                    <th>Name</th>
                    <th>Age</th>
                    <th>Email</th>
                    <th>Edit</th>
                    <th>Delete</th>
                </tr>
            </thead>
            <tbody>
            <% 
            List<UsersPogo> users = (List<UsersPogo>) request.getAttribute("users");
            for (UsersPogo user : users) { 
            %>
                <tr>
                    <td><%= user.getUserid() %></td>
                    <td><%= user.getName() %></td>
                    <td><%= user.getAge() %></td>
                    <td><%= user.getEmail() %></td>
                    <td><a href="http://localhost:8080/LibraryManagementSystem/edituser?id=<%= user.getUserid() %>&op=upd" class="btn btn-primary btn-sm">Edit</a></td>
                    <td><a href="http://localhost:8080/LibraryManagementSystem/edituser?id=<%= user.getUserid() %>&op=del" class="btn btn-danger btn-sm">Delete</a></td>
                </tr>
            <% } %>
            </tbody>
        </table>
    </div>
    <div class="button-group">
        <a href="http://localhost:8080/LibraryManagementSystem/AddUserJsp.jsp" class="btn btn-success">Add User</a>
        <a href="http://localhost:8080/LibraryManagementSystem/admin.jsp?&role=admin" class="btn btn-secondary">Home</a>
    </div>
    <% 
    } else {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
    } 
    %>
</div>
</body>
</html>