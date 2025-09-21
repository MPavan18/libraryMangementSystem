<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" import="com.lib.BooksPogo"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Book</title>
<link rel="stylesheet" href="styles/bookstyle.css">
</head>
<body>
	<%
	BooksPogo book = (BooksPogo) request.getAttribute("book");
	%>
<div class="popup">
    <button class="close-button" onclick="window.location.href='http://localhost:8080/LibraryManagementSystem/ManageBooks?role=admin'">&times;</button>
    <h2>Edit Book</h2>
    
	<form action="http://localhost:8080/LibraryManagementSystem/updatebook"
		method="post">
		<table>
			<tr>
				<th>Bookid</th>
				<td><input type="text" name="Bookid" value=<%=book.getBookid() %>
					readonly></td>
			</tr>
			<tr>
				<th>Title</th>
				<td><input type="text" name="title" value=<%=book.getTitle() %> required></td>
			</tr>
			<tr>
				<th>Author</th>
				<td><input type="text" name="Author" value=<%=book.getAuthor() %> required></td>
			</tr>
			<tr>
				<th>No of Copies</th>
				<td><input type="number" name="NoOfCopies" min="1" value=<%=book.getNoofcopies() %> required></td>
			</tr>
			<tr>
				<th>Availability</th>
				<td><input type="number" name="Availability" min="0" value=<%=book.getAvilability() %> required></td>
			</tr>
			<tr>
				<td colspan="2"><input type="submit" value="update"
					class="submit-button"></td>
			</tr>
		</table>
	</form>
</div>
</body>
</html>