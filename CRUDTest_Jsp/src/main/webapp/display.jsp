<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%@ page import="java.sql.*" %>

<table border="1">
<tr>
    <th>ID</th><th>Name</th><th>Email</th><th>Country</th><th>Action</th>
</tr>

<%
String url = "jdbc:mysql://localhost:3306/company";
String user = "root";
String pass = "root";

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(url, user, pass);

Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM employee");

while(rs.next()){
%>
<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getString("email") %></td>
    <td><%= rs.getString("country") %></td>

    <td>
        <a href="edit.jsp?id=<%= rs.getInt("id") %>">Edit</a>
        <a href="delete.jsp?id=<%= rs.getInt("id") %>">Delete</a>
    </td>
</tr>
<%
}
con.close();
%>
</table>
</body>
</html>