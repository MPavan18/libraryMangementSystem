<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.List,com.lib.BorrowHistoryPogo"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Borrowed Books</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="styles/userborrowedbooks.css">
</head>
<body>
<div class="container mt-5">
    <%
        session = request.getSession(false);
        int userid = Integer.parseInt(request.getParameter("id"));
        if (session != null) {
            List<BorrowHistoryPogo> list = (List<BorrowHistoryPogo>) request.getAttribute("list");
    %>
    <div class="card custom-card shadow p-4">
        <div class="d-flex flex-column  mb-4">
        <div>
         <a href="http://localhost:8080/LibraryManagementSystem/user.jsp?id=<%=userid %>" class="btn btn-outline-primary">Home</a>
        </div>
            <h2 class="page-title text-center">User's Active Borrowed Books</h2>
           
        </div>

        <% if (list != null && !list.isEmpty()) { %>
        <div class="table-responsive">
            <table class="table table-bordered table-hover align-middle text-center">
                <thead class="table-dark">
                    <tr>
                        <th>Borrow ID</th>
                        <th>Book ID</th>
                        <th>Borrowed Date</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (BorrowHistoryPogo l : list) { %>
                    <tr>
                        <td><%= l.getBrid() %></td>
                        <td><%= l.getBookid() %></td>
                        <td><%= l.getBorrowed_date() %></td>
                        <td>
                            <a href="http://localhost:8080/LibraryManagementSystem/returnbook?brid=<%= l.getBrid() %>&bookid=<%= l.getBookid() %>&userid=<%= userid %>" 
                               class="btn btn-sm btn-success">Return</a>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
        <% }
   
        } else {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
        }
    %>
</div>
</body>
</html>
