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

public class RegisterServlet extends HttpServlet  {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		resp.setContentType("text/html");
		PrintWriter out=resp.getWriter();
		
		int age=Integer.parseInt(req.getParameter("age"));
		String name=req.getParameter("name");
		String email=req.getParameter("usermail");
		String pass=req.getParameter("password");
		
		Connection con=null;
		PreparedStatement pst=null;
		ResultSet rs=null;
		try {
			String dburl="jdbc:mysql://localhost:3306/librarymanagementsystem?user=root & password=root1234 & useSSL=false";
			Class.forName("com.mysql.cj.jdbc.Driver");
			con=DriverManager.getConnection(dburl);
			String query1="select email from users where email=?";
			pst=con.prepareStatement(query1);
			pst.setString(1, email);
			rs=pst.executeQuery();
			if(rs.next()) {
				req.setAttribute("ex", "exist");
				RequestDispatcher rd=req.getRequestDispatcher("/register.jsp?");
				rd.forward(req, resp);
			}else {
				String query="insert into users(age,name,email,pass) values(?,?,?,?);";
				pst=con.prepareStatement(query);
				pst.setInt(1, age);
				pst.setString(2, name);
				pst.setString(3, email);
				pst.setString(4, pass);
				int c=pst.executeUpdate();
				if(c>0) {
					RequestDispatcher rd=req.getRequestDispatcher("/registerpop.jsp?op=true");
					rd.forward(req, resp);
				}
				else {
					RequestDispatcher rd=req.getRequestDispatcher("/registerpop.jsp?op=false");
					rd.forward(req, resp);
				}
			}
			
		}
		catch(ClassNotFoundException|SQLException ex) {
			out.println("<h3>Error: exception - " + ex.getMessage() + "</h3>");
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
