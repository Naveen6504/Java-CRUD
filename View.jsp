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
<jsp:include page="Register.html"></jsp:include>
<%@page import="com.*,java.util.*" %>
<% 
out.println("<table border='1' rules='all' align='center'>");
ArrayList<Employee> em=new ArrayList<Employee>();
em=a.view();
out.println("<tr><th>ID</th><th>NAME</th><th>DEPARTMENT</th><th>SALARY</th></tr>");
for(Employee e:em){
   out.println("<tr>");
        out.println("<td>"+e.getId()+"</td>");
        out.println("<td>"+e.getName()+"</td>");
        out.println("<td>"+e.getDept()+"</td>");
        out.println("<td>"+e.getSalary()+"</td>");
		out.println("<td><a href='up.jsp'>update</a></td>");
		out.println("<td><a href='del.jsp'>delete</a></td>");
        out.println("</tr>");

}
out.println("</table>"); 
%>
</body>
</html>