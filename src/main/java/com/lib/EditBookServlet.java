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
import javax.servlet.http.HttpSession;

public class EditBookServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		resp.setContentType("text/html");
		PrintWriter out=resp.getWriter();
		
		HttpSession session=req.getSession(false);
		if(session!=null) {
			int id=Integer.parseInt(req.getParameter("id"));
			String op=req.getParameter("op");
			
			Connection con=null;
			PreparedStatement pst=null;
			ResultSet rs=null;
			try {
				String dburl="jdbc:mysql://localhost:3306/librarymanagementsystem?user=root & password=root1234 & useSSL=false";
				Class.forName("com.mysql.cj.jdbc.Driver");
				con=DriverManager.getConnection(dburl);
				String query="select * from booksdata where bookid=?;";
				pst=con.prepareStatement(query);
				pst.setInt(1, id);
				rs=pst.executeQuery();
				BooksPogo b; 
				if(rs.next()) {
					int bookid=rs.getInt(1);
					String title=rs.getString(2);
					String author=rs.getString(3);
					int noofcopies=rs.getInt(4);
					int avilability=rs.getInt(5);
					b=new BooksPogo(bookid, title, author, noofcopies, avilability);
					
					req.setAttribute("book", b);
					if(op.equalsIgnoreCase("upd")) {
						RequestDispatcher rd=req.getRequestDispatcher("/Editbookjsp.jsp");
						rd.forward(req, resp);
					}
					else if(op.equalsIgnoreCase("del")) {
						RequestDispatcher rd=req.getRequestDispatcher("/Deletebookjsp.jsp");
						rd.forward(req, resp);
					}
					else {
						RequestDispatcher rd=req.getRequestDispatcher("/ShowBook.jsp");
						rd.forward(req, resp);
					}
				}
				else {
					RequestDispatcher rd=req.getRequestDispatcher("/notfoundpopup.jsp");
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
					if(rs!=null) {
						rs.close();
					}
				}
				catch(SQLException e) {
					e.printStackTrace();
				}
			}
		}else{
			resp.sendRedirect(req.getContextPath()+"/login.jsp");
		}
	
	}

}
