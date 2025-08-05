<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<jsp:useBean id="a" class="com.DBcode"></jsp:useBean>
<%@page import="com.*,java.util.*" %>
<%
int id=Integer.parseInt(request.getParameter("id"));
String name=request.getParameter("name");
double salary=Double.parseDouble(request.getParameter("salary"));
int n = a.update(id,name,salary);
String r=(n>0)?"Salary Updated":"Salary Not Updated";
%>
<%= r %>
</body>
</html>