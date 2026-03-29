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
int id = Integer.parseInt(request.getParameter("id"));

String url = "jdbc:mysql://localhost:3306/company";
String user = "root";
String pass = "root";

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(url, user, pass);

PreparedStatement ps = con.prepareStatement("SELECT * FROM employee WHERE id=?");
ps.setInt(1, id);

ResultSet rs = ps.executeQuery();
rs.next();
%>

<form action="edit.jsp" method="post">
    <input type="hidden" name="id" value="<%= id %>">

    Name: <input type="text" name="name" value="<%= ("name") %>"><br>
    Email: <input type="text" name="email" value="<%= ("email") %>"><br>
    Country: <input type="text" name="country" value="<%= ("country") %>"><br>

    <input type="submit" value="Update">
</form>

<%
String name = request.getParameter("name");

if(name != null){
    int uid = Integer.parseInt(request.getParameter("id"));
    String email = request.getParameter("email");
    String country = request.getParameter("country");

    String url1 = "jdbc:mysql://localhost:3306/company";
    String user1 = "root";
    String pass1 = "root";

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con1 = DriverManager.getConnection(url, user, pass);

    PreparedStatement ps1 = con.prepareStatement(
        "UPDATE employee SET name=?, email=?, country=? WHERE id=?"
    );

    ps1.setString(1, name);
    ps1.setString(2, email);
    ps1.setString(3, country);
    ps1.setInt(4, uid);

    ps1.executeUpdate();

    response.sendRedirect("display.jsp");
}
%>
</body>
</html>