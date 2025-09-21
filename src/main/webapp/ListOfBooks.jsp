<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" import="java.util.List,com.lib.BooksPogo"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>List of Books</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link href="styles/listofbooks.css" rel="stylesheet">
</head>
<body>
	<%
session = request.getSession(false);
if (session != null) {
%>
	<div class="container book-container">
		<div class="row">

			<% 
        List<BooksPogo> books = (List<BooksPogo>) request.getAttribute("books");
       %>
			<div>
				<a
					href="http://localhost:8080/LibraryManagementSystem/admin.jsp?&role=admin"
					class="btn btn-secondary btn-sm" id="homebtn">Home</a>
			</div>
			<% 
        if (books != null) {
            for (BooksPogo book : books) {
        %>
			<div class="col-md-4 col-sm-6 mb-4">
				<div class="card book-card">
					<div class="card-body">
						<h5 class="card-title">
							Book ID:
							<%= book.getBookid() %></h5>
						<h6 class="card-subtitle mb-2 text-muted">
							Title:-<%= book.getTitle() %></h6>
						<p class="card-text">
							<strong>Author:</strong>
							<%= book.getAuthor() %><br> <strong>Total Copies:</strong>
							<%= book.getNoofcopies() %><br> <strong>Available
								Copies:</strong>
							<%= book.getAvilability() %>
						</p>
						<div class="d-flex gap-2">
							<a
								href="http://localhost:8080/LibraryManagementSystem/editbook?id=<%= book.getBookid() %>&op=upd"
								class="btn btn-primary btn-sm">Edit</a> <a
								href="http://localhost:8080/LibraryManagementSystem/editbook?id=<%= book.getBookid() %>&op=del"
								class="btn btn-danger btn-sm">Delete</a>
						</div>
					</div>
				</div>
			</div>
			<% 
            }
        } else {
        %>
			<div class="col-12">
				<p class="text-center text-muted">No books available.</p>
			</div>
			<% 
        } 
        %>
		</div>
		<a href="http://localhost:8080/LibraryManagementSystem/AddBook.jsp"
			class="btn btn-success add-book-btn">Add Book</a>
	</div>
	<% 
} else {
    response.sendRedirect(request.getContextPath() + "/login.jsp");
}
%>
</body>
</html>