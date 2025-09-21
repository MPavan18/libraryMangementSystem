<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Book</title>
<link rel="stylesheet" href="styles/bookstyle.css">
</head>
<body>
	<div class="popup">
    <button class="close-button" onclick="window.location.href='http://localhost:8080/LibraryManagementSystem/ManageBooks?role=admin'">&times;</button>
    <h2>Add New Book</h2>
    <form action="http://localhost:8080/LibraryManagementSystem/addbook" method="post">
        <table>
            <tr>
                <th>Title</th>
                <td><input type="text" name="title" required></td>
            </tr>
            <tr>
                <th>Author</th>
                <td><input type="text" name="Author" required></td>
            </tr>
            <tr>
                <th>No. of Copies</th>
                <td><input type="number" name="NoOfCopies" min="1" required></td>
            </tr>
            <tr>
                <th>Availability</th>
                <td><input type="number" name="Availability" min="0" required></td>
            </tr>
            <tr>
                <td colspan="2"><input type="submit" value="Add Book" class="submit-button"></td>
            </tr>
        </table>
    </form>
</div>
</body>
</html>