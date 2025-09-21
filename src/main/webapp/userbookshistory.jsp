<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" import="java.util.List,com.lib.BorrowHistoryPogo"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User borrowed History</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link href="styles/userhistory.css" rel="stylesheet">
</head>
<body>
	 <%
    session = request.getSession(false);
    if (session != null) {
    	int userid=Integer.parseInt(request.getParameter("id"));
    %>
    <div class="container mt-5">
        <h2 class="text-center mb-4">User Borrowed History</h2>
        <table class="table table-striped table-hover table-bordered">
            <thead class="table-dark">
                <tr>
                    <th scope="col">Borrow ID</th>
                    <th scope="col">Book ID</th>
                    <th scope="col">Borrow Date</th>
                    <th scope="col">Return Date</th>
                    <th scope="col">Status</th>
                </tr>
            </thead>
            <tbody>
                <%
                List<BorrowHistoryPogo> bh = (List<BorrowHistoryPogo>) request.getAttribute("books");
                if (bh != null && !bh.isEmpty()) {
                    for (BorrowHistoryPogo b : bh) {
                %>
                <tr>
                    <td><%=b.getBrid()%></td>
                    <td><%=b.getBookid()%></td>
                    <td><%=b.getBorrowed_date()%></td>
                    <td><%=b.getReturn_date() != null ? b.getReturn_date() : "Not Returned"%></td>
                    <td>
                        <span class="badge <%= b.getStatus().equals("Returned") ? "bg-success" : "bg-warning" %>">
                            <%=b.getStatus()%>
                        </span>
                    </td>
                </tr>
                <%
                    }
                } else {
                %>
                <tr>
                    <td colspan="5" class="text-center">No borrow history found.</td>
                </tr>
                <%
                }
                %>
            </tbody>
        </table>
        <div class="text-center mt-3">
            <a href="http://localhost:8080/LibraryManagementSystem/user.jsp?id=<%=userid %>" class="btn btn-primary">Back</a>
        </div>
    </div>
    <%
    } else {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
    }
    %>
</body>
</html>