package com.lib.userpanel;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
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

public class Userbookshistoryservlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		resp.setContentType("text/html");
		PrintWriter out=resp.getWriter();
		HttpSession session=req.getSession(false);
		if(session!=null) {
			Connection con=null;
			PreparedStatement pst=null;
			ResultSet rs=null;
			int userid=Integer.parseInt(req.getParameter("id"));
			try {
				Class.forName("com.mysql.cj.jdbc.Driver");
				String dburl="jdbc:mysql://localhost:3306/librarymanagementsystem?user=root & password=root1234 & useSSL=false";
				con=DriverManager.getConnection(dburl);
				String query="select brid,bookid,borrow_date,return_date,status from booksborrowed where userid=?";
				pst=con.prepareStatement(query);
				pst.setInt(1, userid);
				rs=pst.executeQuery();
				List<BorrowHistoryPogo> bh=new ArrayList<>();
				while(rs.next()) {
					int brid=rs.getInt(1);
					int bookid=rs.getInt(2);
					String borrow_date=rs.getString(3);
					String return_date=rs.getString(4);
					String status=rs.getString(5);
					BorrowHistoryPogo b=new BorrowHistoryPogo(brid, bookid, borrow_date, return_date, status);
					bh.add(b);
				}
				if(bh.size()==0) {
					RequestDispatcher rd=req.getRequestDispatcher("/usernobookspopup.jsp?id="+userid);
					rd.forward(req, resp);
				}else {
					req.setAttribute("books", bh);
					RequestDispatcher rd=req.getRequestDispatcher("/userbookshistory.jsp?id="+userid);
					rd.forward(req, resp);
				}
				
			} catch (ClassNotFoundException e) {
				out.println("<h3>Error: exception - " + e.getMessage() + "</h3>");
			}
			catch (SQLException e) {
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
					e.printStackTrace();
				}
			}
		}else {
			resp.sendRedirect(req.getContextPath()+"/login.jsp");
		}
		
		
	}

}
