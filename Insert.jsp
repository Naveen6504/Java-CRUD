<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<jsp:useBean id="a" class="com.DBcode"></jsp:useBean>
<%@page import="com.DBcode" %>
<%
String name=request.getParameter("name");
String dept=request.getParameter("dept");
double salary=Double.parseDouble(request.getParameter("salary"));
int n=a.insert(name, dept, salary);
String r=(n>0)?"Regsitered Succesfully":"Not Registered";
%>
<%= r %>
</body>
</html>