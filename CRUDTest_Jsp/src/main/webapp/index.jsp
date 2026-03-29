<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2>Welcome To My Mini Project CRUD Operation Using Jsp</h2>

<%@ page import="java.sql.*" %>

<form action="addEmployee.jsp" method="post">
    Name: <input type="text" name="name"><br>
    Email: <input type="text" name="email"><br>
   
    Country :<select name="country" style="width :150px">
<br>
<option>India</option>
<option>USA</option>
<option>UK</option>
<option>Others</option>
</select> <br>
     <input type="submit" value="Save Employee details"><br>
</form>
<a href="display.jsp"> View Employee</a>

</body>
</html>