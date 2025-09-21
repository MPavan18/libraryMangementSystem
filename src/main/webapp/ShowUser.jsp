<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="com.lib.UsersPogo"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>show user</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
<link rel="stylesheet" href="styles/userstyle.css">
</head>
<body>
<%
UsersPogo user = (UsersPogo) request.getAttribute("user");
	%>
	<div class="popup">
    <button class="close-button" onclick="window.location.href='http://localhost:8080/LibraryManagementSystem/borrowHistory?role=admin'">&times;</button>
    <h2 class="text-center mb-4">User Data</h2>
        <table class="table table-borderless">
        <tr>
                <th><label for="id">UserId</label></th>
                <td style="color:#737373">:-<%=user.getUserid() %></td>
            </tr>
            <tr>
                <th><label for="name">Name</label></th>
                <td style="color:#737373">:-<%=user.getName() %> </td>
            </tr>
            <tr>
                <th><label for="age">Age</label></th>
                <td style="color:#737373">:-<%=user.getAge()%> </td>
            </tr>
            <tr>
                <th><label for="email">Email</label></th>
                <td style="color:#737373">:-<%=user.getEmail() %> </td>
            </tr>
        </table>
</div>
</body>
</html>