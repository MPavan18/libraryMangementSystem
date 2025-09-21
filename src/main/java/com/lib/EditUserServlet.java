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

public class EditUserServlet extends HttpServlet {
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
				String query="select id,name,age,email,pass from users where id=?;";
				pst=con.prepareStatement(query);
				pst.setInt(1, id);
				rs=pst.executeQuery();
				UsersPogo u;
				if(rs.next()) {
					int userid=rs.getInt(1);
					String name=rs.getString(2);
					int age=rs.getInt(3);
					String email=rs.getString(4);
					String pass=rs.getString(5);
					u=new UsersPogo(userid, name, age, email,pass);
					req.setAttribute("user", u);
					if(op.equalsIgnoreCase("upd")) {
						RequestDispatcher rd=req.getRequestDispatcher("/EditUserJsp.jsp");
						rd.forward(req, resp);
					}
					else if(op.equals("del")) {
						RequestDispatcher rd=req.getRequestDispatcher("/DeleteUserJsp.jsp");
						rd.forward(req, resp);
					}
					else {
						RequestDispatcher rd=req.getRequestDispatcher("/ShowUser.jsp?");
						rd.forward(req, resp);
					}
				}
				else {
					out.println("<h2>user id not found</h2>");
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
