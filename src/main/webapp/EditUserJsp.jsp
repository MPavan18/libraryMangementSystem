<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="com.lib.UsersPogo"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update user</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
<link rel="stylesheet" href="styles/userstyle.css">
</head>
<body>
<%
UsersPogo user = (UsersPogo) request.getAttribute("user");
	%>
	<div class="popup">
    <button class="close-button" onclick="window.location.href='http://localhost:8080/LibraryManagementSystem/ManageUsers?role=admin'">&times;</button>
    <h2 class="text-center mb-4">Update User</h2>
    <form action="http://localhost:8080/LibraryManagementSystem/updateuser" method="post">
        <table class="table table-borderless">
        <tr>
                <th><label for="name">UserId</label></th>
                <td><input type="text" id="name" name="userid" class="form-control"  value=<%=user.getUserid() %> readonly></td>
            </tr>
            <tr>
                <th><label for="name">Name</label></th>
                <td><input type="text" id="name" name="name" class="form-control"  value=<%=user.getName() %> required></td>
            </tr>
            <tr>
                <th><label for="age">Age</label></th>
                <td><input type="number" id="age" name="age" class="form-control" value=<%=user.getAge()%> required></td>
            </tr>
            <tr>
                <th><label for="email">Email</label></th>
                <td><input type="email" id="email" name="email" class="form-control" value=<%=user.getEmail() %> required></td>
            </tr>
            <tr>
                <th><label for="pass">Password</label></th>
                <td><input type="password" id="pass" name="pass" class="form-control" value=<%=user.getPass() %> required></td>
            </tr>
            <tr>
                <td colspan="2" class="text-center">
                    <input type="submit" value="update" class="btn btn-success">
                </td>
            </tr>
        </table>
    </form>
</div>
</body>
</html>