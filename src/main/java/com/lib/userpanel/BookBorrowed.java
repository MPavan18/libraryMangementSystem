package com.lib.userpanel;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class BookBorrowed extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		resp.setContentType("text/html");
		PrintWriter out=resp.getWriter();
		HttpSession session=req.getSession(false);
		int userid=Integer.parseInt(req.getParameter("userid"));
		int bookid=Integer.parseInt(req.getParameter("bookid"));
		if(session!=null) {
			Connection con=null;
			PreparedStatement pst=null;
			ResultSet rs=null;

			try {
				String dburl="jdbc:mysql://localhost:3306/librarymanagementsystem?user=root & password=root1234 & useSSL=false";
				Class.forName("com.mysql.cj.jdbc.Driver");
				con=DriverManager.getConnection(dburl);
				String query="select availability from booksdata where bookid=?";
				pst=con.prepareStatement(query);
				pst.setInt(1, bookid);
				rs=pst.executeQuery();
				if(rs.next()) {
					if(rs.getInt(1)<=0) {
						out.println("<h4>The book is currently un-available</h4><br><br>");
						out.println("<a href=\"http://localhost:8080/LibraryManagementSystem/user.jsp\">Home</a>");
					}
					else {
						String query1="insert into booksborrowed(userid,bookid,borrow_date,return_date,status)values(?,?,curdate(),null,\"borrowed\")";
						pst=con.prepareStatement(query1);
						pst.setInt(1, userid);
						pst.setInt(2, bookid);
						int c=pst.executeUpdate();
						if(c>0) {
							String query2="update booksdata set availability=availability-1 where bookid=?";
							pst=con.prepareStatement(query2);
							pst.setInt(1, bookid);
							int c1=pst.executeUpdate();
							if(c1>0) {
								RequestDispatcher rd=req.getRequestDispatcher("/borrowbookpopup.jsp?&id="+userid);
								rd.forward(req, resp);
							}
							else {
								out.println("<h4>unable to update the booksdata's availablility column</h4><br><br>");
								out.println("<a href=\"http://localhost:8080/LibraryManagementSystem/ManageBooks?role=user&id="+userid+"\">Back</a>");	
							}
						}
						else {
							out.println("<h4>unable to insert the data in booksborrowed table</h4><br><br>");
							out.println("<a href=\"http://localhost:8080/LibraryManagementSystem/ManageBooks?role=user&id="+userid+"\">Back</a>");	
						}
					}

				}
				else {
					out.println("<h4>book id not found<h4>");
					out.println("<a href=\"http://localhost:8080/LibraryManagementSystem/ManageBooks?role=user&id="+userid+"\">Back</a>");
				}

			} catch (ClassNotFoundException|SQLException e) {
				out.println("<h3>Error: exception - " + e.getMessage() + "</h3>");
			}finally {
				try {
					if(con!=null) {
						con.close();
					}
					if(pst!=null) {
						pst.close();
					}
					if(rs!=null) {
						rs.close();
					}
				}
				catch(SQLException e) {
					out.println("<h3>Error: exception - " + e.getMessage() + "</h3>");
				}
			}

		}else {
			resp.sendRedirect(req.getContextPath()+"/login.jsp");
		}
	}

}
