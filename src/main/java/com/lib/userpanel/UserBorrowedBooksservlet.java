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

public class UserBorrowedBooksservlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		resp.setContentType("text/html");
		PrintWriter out=resp.getWriter();
		HttpSession session=req.getSession(false);
		int userid=Integer.parseInt(req.getParameter("id"));
		String role=req.getParameter("role");
		if(session!=null && role.equalsIgnoreCase("user")) {
			Connection con=null;
			PreparedStatement pst=null;
			ResultSet rs=null;

			try {
				String dburl="jdbc:mysql://localhost:3306/librarymanagementsystem?user=root & password=root1234 & useSSL=false";
				Class.forName("com.mysql.cj.jdbc.Driver");
				con=DriverManager.getConnection(dburl);
				String query="select brid,bookid,borrow_date from booksborrowed where userid=? and status=\"borrowed\";";
				pst=con.prepareStatement(query);
				pst.setInt(1, userid);
				rs=pst.executeQuery();
				List<BorrowHistoryPogo> list=new ArrayList<>();
				while(rs.next()) {
					int brid=rs.getInt(1);
					int bookid=rs.getInt(2);
					String borrow_date=rs.getString(3);
					BorrowHistoryPogo bph=new BorrowHistoryPogo(brid, bookid, borrow_date);
					list.add(bph);
				}
				if(list.size()<=0) {
					RequestDispatcher rd=req.getRequestDispatcher("/usernobookspopup.jsp?id="+userid);
					rd.forward(req, resp);
				}
				else {
					req.setAttribute("list", list);
					RequestDispatcher rd=req.getRequestDispatcher("/userborrowbooks.jsp?id="+userid);
					rd.forward(req, resp);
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
					e.printStackTrace();
				}
			}
		}else {
			resp.sendRedirect(req.getContextPath()+"/login.jsp");
		}
	}

}
