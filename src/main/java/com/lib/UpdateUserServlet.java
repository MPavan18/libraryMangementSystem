package com.lib;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class UpdateUserServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		resp.setContentType("text/html");
		PrintWriter out=resp.getWriter();
		int userid=Integer.parseInt(req.getParameter("userid"));
		String name=req.getParameter("name");
		int age=Integer.parseInt(req.getParameter("age"));
		String email=req.getParameter("email");
		String pass=req.getParameter("pass");
		
		Connection con=null;
		PreparedStatement pst=null;
		
		try {
			String dburl="jdbc:mysql://localhost:3306/librarymanagementsystem?user=root & password=root1234 & useSSL=false";
			Class.forName("com.mysql.cj.jdbc.Driver");
			con=DriverManager.getConnection(dburl);
			String query="update users set name=?,age=?,email=?,pass=? where id=?;";
			pst=con.prepareStatement(query);
			pst.setString(1, name);
			pst.setInt(2, age);
			pst.setString(3, email);
			pst.setString(4, pass);
			pst.setInt(5, userid);
			int c=pst.executeUpdate();
			if(c>0) {
				RequestDispatcher rd=req.getRequestDispatcher("/updatepopup.jsp?h=u&op=true");
				rd.forward(req, resp);
			}
			else {
				RequestDispatcher rd=req.getRequestDispatcher("/updatepopup.jsp?h=u&op=false");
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
