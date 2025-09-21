<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="com.lib.BooksPogo"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Book data</title>
<link rel="stylesheet" href="styles/bookstyle.css">
</head>
<body>
<%
	BooksPogo book = (BooksPogo) request.getAttribute("book");
	%>
	<div class="popup">
		<button class="close-button"
			onclick="window.location.href='http://localhost:8080/LibraryManagementSystem/borrowHistory?role=admin'">&times;</button>
		<h2>Book Data</h2>	
			<table>
				<tr>
					<th>Bookid</th>
					<td style="color:#737373">:- <%= book.getBookid()%></td>
				</tr>
				<tr>
					<th>Title</th>
					<td style="color:#737373">:- <%= book.getTitle()%></td>
				</tr>
				<tr>
					<th>Author</th>
					<td style="color:#737373">:- <%= book.getAuthor()%></td>
				</tr>
				<tr>
					<th>No of Copies</th>
					<td style="color:#737373">:-
						<%= book.getNoofcopies()%> </td>
				</tr>
				<tr>
					<th>Availabile Copies</th>
					<td  style="color:#737373">:- <%= book.getAvilability()%> </td>
				</tr>
			</table>
		
	</div>
</body>
</html>