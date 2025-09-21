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

public class LoginServlet extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		resp.setContentType("text/html");
		PrintWriter out=resp.getWriter();
		String email=req.getParameter("usermail");
		String pass=req.getParameter("password");
		Connection con=null;
		PreparedStatement pst=null;
		ResultSet rs=null;
		try {
			String dburl="jdbc:mysql://localhost:3306/librarymanagementsystem?user=root & password=root1234 & useSSL=false";
			Class.forName("com.mysql.cj.jdbc.Driver");
			con=DriverManager.getConnection(dburl);
			String query="select id,roleof,name from users where email=? and pass=?";
			pst=con.prepareStatement(query);
			pst.setString(1, email);
			pst.setString(2, pass);
			rs=pst.executeQuery();
			if(rs.next()) {
				HttpSession session=req.getSession(true);
				String role=rs.getString(2);
				String name=rs.getString(3);
				if(role.equalsIgnoreCase("admin")) {
					RequestDispatcher rd=req.getRequestDispatcher("/admin.jsp?&role=admin");
					rd.forward(req, resp);
				}else {
					int id=rs.getInt(1);
					RequestDispatcher rd=req.getRequestDispatcher("/user.jsp?id="+id);
					rd.forward(req, resp);
				}
			}
			else {
				req.setAttribute("check", "fail");
				RequestDispatcher rd=req.getRequestDispatcher("/loginjsp");
				rd.forward(req, resp);
				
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
				if(rs!=null) {
					rs.close();
				}
			}
			catch(SQLException e) {
				e.printStackTrace();
			}
		}
	}
}
