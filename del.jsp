<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<jsp:include page="Register.html"></jsp:include>
<h2>Please fill below form to Delete details</h2>
<form action="Delete.jsp">
<table>
<tr>
<td>Enter ID</td>
<td> <input type="number" name="id"></td>
</tr>
<tr>
<td>Enter NAME</td>
<td> <input type="text" name="name"></td>
</tr>
<tr>
<th><input type="Submit" value="DELETE"></th>
<th><input type="reset" value="CANCEL"></th>
</table>
</form>

</body>
</html>