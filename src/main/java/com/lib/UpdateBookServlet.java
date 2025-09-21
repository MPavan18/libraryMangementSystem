package com.lib;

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

public class UpdateBookServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		resp.setContentType("text/html");
		PrintWriter out=resp.getWriter();
		int id=Integer.parseInt(req.getParameter("Bookid"));
		String title=req.getParameter("title");
		String Author=req.getParameter("Author");
		int NoOfCopies=Integer.parseInt(req.getParameter("NoOfCopies"));
		int Availability=Integer.parseInt(req.getParameter("Availability"));
		
		Connection con=null;
		PreparedStatement pst=null;
		
		try {
			String dburl="jdbc:mysql://localhost:3306/librarymanagementsystem?user=root & password=root1234 & useSSL=false";
			Class.forName("com.mysql.cj.jdbc.Driver");
			con=DriverManager.getConnection(dburl);
			String query="update booksdata set title=?,author=?,Noofcopies=?,availability=? where bookid=?;";
			pst=con.prepareStatement(query);
			pst.setInt(5, id);
			pst.setString(1, title);
			pst.setString(2, Author);
			pst.setInt(3, NoOfCopies);
			pst.setInt(4, Availability);
			int c=pst.executeUpdate();
			if(c>0) {
				RequestDispatcher rd=req.getRequestDispatcher("/updatepopup.jsp?h=b&op=true");
				rd.forward(req, resp);
			}
			else {
				RequestDispatcher rd=req.getRequestDispatcher("/updatepopup.jsp?h=b&op=false");
				rd.forward(req, resp);
			}
		}
		catch(ClassNotFoundException ex) {
			out.println("<h3>Error: exception - " + ex.getMessage() + "</h3>");
		}
		catch(SQLException ex) {
			out.println("<h1>Error: exception - " + ex.getMessage() + "</h1>");
		}
		finally {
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
	}

}
