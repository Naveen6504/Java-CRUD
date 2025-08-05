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
<h2>Please fill below form to update details</h2>
<form action="Update.jsp">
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
<td>Enter UPDATED salary</td>
<td> <input type="number" name="salary"></td>
</tr>
<tr>
<th><input type="Submit" value="UPDATE"></th>
<th><input type="reset" value="CANCEL"></th>
</table>
</form>

</body>
</html>