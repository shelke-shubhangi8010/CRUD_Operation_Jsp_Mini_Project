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

<%
String name = request.getParameter("name");

if(name != null){
    String email = request.getParameter("email");
    String country = request.getParameter("country");

    String url = "jdbc:mysql://localhost:3306/company";
    String user = "root";
    String pass = "root";

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(url, user, pass);

    PreparedStatement ps = con.prepareStatement(
        "INSERT INTO employee(name,email,country) VALUES(?,?,?)"
    );

    ps.setString(1, name);
    ps.setString(2, email);
    ps.setString(3, country);

    ps.executeUpdate();
    out.println("Inserted Successfully");

    con.close();
}
%>
</body>
</html>