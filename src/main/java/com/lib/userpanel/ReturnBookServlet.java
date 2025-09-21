package com.lib.userpanel;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.lib.BorrowHistoryPogo;

public class ReturnBookServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		resp.setContentType("text/html");
		PrintWriter out=resp.getWriter();
		HttpSession session=req.getSession(false);
		int brid=Integer.parseInt(req.getParameter("brid"));
		int bookid=Integer.parseInt(req.getParameter("bookid"));
		int userid=Integer.parseInt(req.getParameter("userid"));
		if(session!=null) {
			Connection con=null;
			PreparedStatement pst=null;
			try {
				String dburl="jdbc:mysql://localhost:3306/librarymanagementsystem?user=root & password=root1234 & useSSL=false";
				Class.forName("com.mysql.cj.jdbc.Driver");
				con=DriverManager.getConnection(dburl);
				String query="update booksborrowed set return_date=curdate(),status=\"returned\" where brid=?";
				pst=con.prepareStatement(query);
				pst.setInt(1, brid);
				int c=pst.executeUpdate();
				if(c>0) {
					String query2="update booksdata set availability=availability+1 where bookid=?;";
					pst=con.prepareStatement(query2);
					pst.setInt(1, bookid);
					int c1=pst.executeUpdate();
					if(c1>0) {
						RequestDispatcher rd=req.getRequestDispatcher("returnbookpopup.jsp?id="+userid);
						rd.forward(req, resp);
					}
					else {
						out.println("<h4>booksdata not updated</h4><br><br>");
						out.println("<a href=\"http://localhost:8080/LibraryManagementSystem/user.jsp\">Home</a>");
					}
				}
				else {
					out.println("<h4>booksborrowed is unable to updates</h4><br><br>");
					out.println("<a href=\"http://localhost:8080/LibraryManagementSystem/user.jsp\">Home</a>");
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
				}
				catch(SQLException e) {
					e.printStackTrace();
				}
			}
		}else {
			resp.sendRedirect(req.getContextPath()+"/login.jsp");
		}
	}

}
