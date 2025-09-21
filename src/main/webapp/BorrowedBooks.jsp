<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.List,com.lib.BorrowHistoryPogo"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Borrowed History</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="styles/borrowhistorystyle.css" rel="stylesheet">
</head>
<body>
<%
session = request.getSession(false);
if (session != null) {
%>
<div class="container">
<a href="http://localhost:8080/LibraryManagementSystem/admin.jsp?role=admin" class="btn-home">Back to Home</a>
    <h2 class="text-center mb-4">Borrow History</h2>
    <table class="table table-bordered">
        <thead>
            <tr>
                <th>Borrow ID</th>
                <th>User ID</th>
                <th>Book ID</th>
                <th>Borrow Date</th>
                <th>Return Date</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
        <% List<BorrowHistoryPogo> bh = (List<BorrowHistoryPogo>) request.getAttribute("borrow"); %>
        <% for (BorrowHistoryPogo b : bh) { %>
            <tr>
               <td><%=b.getBrid() %></td>
                <td><a href="http://localhost:8080/LibraryManagementSystem/edituser?id=<%= b.getUserid() %>&op=sho" class="text-decoration-none"><%= b.getUserid() %></a></td>
                <td><a href="http://localhost:8080/LibraryManagementSystem/editbook?id=<%= b.getBookid() %>&op=sho" class="text-decoration-none"><%= b.getBookid() %></a></td>
                <td><%= b.getBorrowed_date() %></td>
                <td><%=b.getReturn_date() != null ? b.getReturn_date() : "Not Returned"%></td>
                <td><%= b.getStatus() %></td>
            </tr>
        <% } %>
        </tbody>
    </table>
</div>
<% } else { 
     response.sendRedirect(request.getContextPath() + "/login.jsp"); 
     }%>
</body>
</html>