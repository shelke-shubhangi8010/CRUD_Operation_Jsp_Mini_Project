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

<%
String sid = request.getParameter("id");
if(sid!=null){
	int id=Integer.parseInt(sid);
String url = "jdbc:mysql://localhost:3306/company";
String user = "root";
String pass = "root";


Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(url, user, pass);

PreparedStatement ps = con.prepareStatement("DELETE FROM employee WHERE id=?");
ps.setInt(1, id);

ps.executeUpdate();

response.sendRedirect("display.jsp");

con.close();
}else{
	out.print("Id is missing");
}
%>
</body>
</html>