<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.List,com.lib.BooksPogo"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Books list in the library</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link href="styles/listofbooks.css" rel="stylesheet">
</head>
<body>
<%
session = request.getSession(false);
int id =Integer.parseInt(request.getParameter("id"));
if (session != null ) {
%>
<div class="container book-container">
<a href="http://localhost:8080/LibraryManagementSystem/user.jsp?id=<%= id %>" 
       class="btn btn-secondary home-btn">Home</a>
    <h2 class="text-center">Books in the Library</h2>
    <div class="row">
        <% 
        List<BooksPogo> books = (List<BooksPogo>) request.getAttribute("books"); 
        if (books != null && !books.isEmpty()) {
            for (BooksPogo book : books) {
        %>
        <div class="col-md-4 col-sm-6 mb-4">
            <div class="card book-card">
                <div class="card-body">
                    <h5 class="card-title">Book ID: <%= book.getBookid() %></h5>
                    <h6 class="card-subtitle mb-2 text-muted"><%= book.getTitle() %></h6>
                    <p class="card-text">
                        <strong>Author:</strong> <%= book.getAuthor() %><br>
                        <strong>Total Copies:</strong> <%= book.getNoofcopies() %><br>
                        <strong>Available Copies:</strong> <%= book.getAvilability() %>
                    </p>
                    <a href="http://localhost:8080/LibraryManagementSystem/bookborrow?bookid=<%= book.getBookid() %>&userid=<%= id %>" 
                       class="btn btn-primary btn-sm">Borrow</a>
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
    
</div>
<% 
} else {
    response.sendRedirect(request.getContextPath() + "/login.jsp");
}
%>
</body>
</html>