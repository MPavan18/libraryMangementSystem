package com.lib;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class ManageBooksServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		resp.setContentType("text/html");
		PrintWriter out=resp.getWriter();
		HttpSession session=req.getSession(false);
		String role=req.getParameter("role");
		if(session!=null && (role.equals("admin"))|| role.equals("user")) {
			Connection con=null;
			Statement pst=null;
			ResultSet rs=null;
			RequestDispatcher rd;
			try {
				String dburl="jdbc:mysql://localhost:3306/librarymanagementsystem?user=root & password=root1234 & useSSL=false";
				Class.forName("com.mysql.cj.jdbc.Driver");
				con=DriverManager.getConnection(dburl);
				String query="select * from booksdata;";
				pst=con.createStatement();
				rs=pst.executeQuery(query);
				List<BooksPogo> books=new ArrayList<>();
				while(rs.next()) {
					int bookid=rs.getInt(1);
					String title=rs.getString(2);
					String author=rs.getString(3);
					int noofcopies=rs.getInt(4);
					int avilability=rs.getInt(5);
					BooksPogo b=new BooksPogo(bookid, title, author, noofcopies, avilability);
					books.add(b);
				}
				req.setAttribute("books", books);
				if(role.equals("admin")) {
					rd=req.getRequestDispatcher("/ListOfBooks.jsp");
					rd.forward(req, resp);
				}
				else {
					String id=req.getParameter("id");
					rd=req.getRequestDispatcher("/AllBooks.jsp?id="+id);
					rd.forward(req, resp);
				}
				
			}
			catch(ClassNotFoundException ex) {
				out.println("<h3>Error: exception - " + ex.getMessage() + "</h3>");
			}
			catch(SQLException ex) {
				out.println("<h1>Error: exception - " + ex.getMessage() + "</h1>");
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
					e.printStackTrace();
				}
			}
		}else {
			resp.sendRedirect(req.getContextPath()+"/login.jsp");
		}	
		
	}

}
