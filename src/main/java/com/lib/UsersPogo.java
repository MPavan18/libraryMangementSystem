package com.lib;

public class UsersPogo {
	int userid;
	String name;
	int age;
	String email;
	String pass;
	public UsersPogo(int userid, String name, int age, String email) {
		this.userid = userid;
		this.name = name;
		this.age = age;
		this.email = email;
	}public UsersPogo(int userid, String name, int age, String email,String pass) {
		this.userid = userid;
		this.name = name;
		this.age = age;
		this.email = email;
		this.pass=pass;
	}
	public String getPass() {
		return pass;
	}
	public void setPass(String pass) {
		this.pass = pass;
	}
	public int getUserid() {
		return userid;
	}
	public void setUserid(int userid) {
		this.userid = userid;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public int getAge() {
		return age;
	}
	public void setAge(int age) {
		this.age = age;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	
}
