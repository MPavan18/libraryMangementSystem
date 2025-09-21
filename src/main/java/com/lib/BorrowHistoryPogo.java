package com.lib;

public class BorrowHistoryPogo {
	int brid;
	int userid;
	int bookid;
	String borrowed_date;
	String return_date;
	String status;
	public BorrowHistoryPogo(int brid, int userid, int bookid, String borrowed_date, String return_date,
			String status) {
		this.brid = brid;
		this.userid = userid;
		this.bookid = bookid;
		this.borrowed_date = borrowed_date;
		this.return_date = return_date;
		this.status = status;
	}
	public BorrowHistoryPogo( int brid,int bookid, String borrowed_date) {
		this.brid=brid;
		this.bookid = bookid;
		this.borrowed_date = borrowed_date;
	}
	public BorrowHistoryPogo(int brid,int bookid, String borrowed_date, String return_date,
			String status) {
		this.brid = brid;
		this.bookid = bookid;
		this.borrowed_date = borrowed_date;
		this.return_date = return_date;
		this.status = status;
	}
	public int getBrid() {
		return brid;
	}
	public void setBrid(int brid) {
		this.brid = brid;
	}
	public int getUserid() {
		return userid;
	}
	public void setUserid(int userid) {
		this.userid = userid;
	}
	public int getBookid() {
		return bookid;
	}
	public void setBookid(int bookid) {
		this.bookid = bookid;
	}
	public String getBorrowed_date() {
		return borrowed_date;
	}
	public void setBorrowed_date(String borrowed_date) {
		this.borrowed_date = borrowed_date;
	}
	public String getReturn_date() {
		return return_date;
	}
	public void setReturn_date(String return_date) {
		this.return_date = return_date;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	
}
