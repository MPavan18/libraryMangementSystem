<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" import="java.util.List,com.lib.BooksPogo"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete book</title>
<link rel="stylesheet" href="styles/bookstyle.css">
</head>
<body>
	<%
	BooksPogo book = (BooksPogo) request.getAttribute("book");
	int Bookid = book.getBookid();
	String title = book.getTitle();
	String Author = book.getAuthor();
	int NoOfCopies = book.getNoofcopies();
	int Availability = book.getAvilability();
	%>
	<div class="popup">
		<button class="close-button"
			onclick="window.location.href='http://localhost:8080/LibraryManagementSystem/ManageBooks?role=admin'">&times;</button>
		<h2>Are you sure you want to delete the following data</h2>	
		<form
			action="http://localhost:8080/LibraryManagementSystem/deletebook"
			method="post">
			<table>
				<tr>
					<th>Bookid</th>
					<td><input type="text" name="Bookid" value=<%=Bookid%>
						readonly></td>
				</tr>
				<tr>
					<th>Title</th>
					<td><input type="text" name="title" value=<%=title%> readonly></td>
				</tr>
				<tr>
					<th>Author</th>
					<td><input type="text" name="Author" value=<%=Author%>
						readonly></td>
				</tr>
				<tr>
					<th>No of Copies</th>
					<td><input type="number" name="NoOfCopies"
						value=<%=NoOfCopies%> readonly></td>
				</tr>
				<tr>
					<th>Availability</th>
					<td><input type="number" name="Availability"
						value=<%=Availability%> readonly></td>
				</tr>
				<tr>
					<td colspan="2"><input type="submit" value="delete"
						style="background-color: #990000" class="submit-button"></td>
				</tr>
			</table>
		</form>	
	</div>
</body>
</html>