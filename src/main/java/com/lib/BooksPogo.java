package com.lib;

public class BooksPogo {
	int bookid;
	String title;
	String author;
	int noofcopies;
	int avilability;
	public BooksPogo(int bookid, String title, String author, int noofcopies, int avilability) {
		this.bookid = bookid;
		this.title = title;
		this.author = author;
		this.noofcopies = noofcopies;
		this.avilability = avilability;
	}
	public int getBookid() {
		return bookid;
	}
	public void setBookid(int bookid) {
		this.bookid = bookid;
	}
	public String getTitle() {
		return title;
	}
	public void setTitle(String title) {
		this.title = title;
	}
	public String getAuthor() {
		return author;
	}
	public void setAuthor(String author) {
		this.author = author;
	}
	public int getNoofcopies() {
		return noofcopies;
	}
	public void setNoofcopies(int noofcopies) {
		this.noofcopies = noofcopies;
	}
	public int getAvilability() {
		return avilability;
	}
	public void setAvilability(int avilability) {
		this.avilability = avilability;
	}
	
	

}
