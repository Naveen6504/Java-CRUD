package com;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

public class DBcode {
Connection con;
public DBcode(){
	try {
		Class.forName("com.mysql.cj.jdbc.Driver");
		con = DriverManager.getConnection("jdbc:mysql://127.0.0.1:3306/cruddb", "root", "database");
	}
	catch(SQLException|ClassNotFoundException e) {
		e.printStackTrace();
	}
}
public int insert(String name,String dept,double salary) throws SQLException {
	String q="insert into emp (name,dept,salary) values (?,?,?)";
	PreparedStatement pst=con.prepareStatement(q);
	pst.setString(1, name);
	pst.setString(2, dept);
	pst.setDouble(3, salary);
	int n = pst.executeUpdate();
	return n;
}
public ArrayList<Employee> view() throws SQLException{
	ArrayList<Employee> al=new ArrayList<Employee>();
	String q="select * from emp";
	PreparedStatement pst=con.prepareStatement(q);
	ResultSet rs =pst.executeQuery();
	while(rs.next()) {
		int id=rs.getInt(1);
		String name=rs.getString(2);
		String dept=rs.getString(3);
		double salary=rs.getDouble(4);
		Employee emp=new Employee(id,name,dept,salary);
		al.add(emp);
	}
	return al;
}
public int update(int id,String name,double salary) throws SQLException {
	String q="update emp set salary=?  where id=? and name=?";
	PreparedStatement pst=con.prepareStatement(q);
	pst.setInt(2,id);
	pst.setString(3,name);
	pst.setDouble(1, salary);		
	int n=pst.executeUpdate();
	return n;
}

public int delete(int id, String name) throws SQLException {
	String q="delete from emp where id=? and name=?";
	PreparedStatement pst=con.prepareStatement(q);
	pst.setInt(1, id);
	pst.setString(2, name);
	int n=pst.executeUpdate();
	return n;
}
}
