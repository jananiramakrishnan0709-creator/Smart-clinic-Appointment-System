<%-- 
    Document   : updatepatient
    Created on : 26 May 2026, 10:18:45 am
    Author     : Ram
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%@ page import="java.sql.*" %>

<%
int id = Integer.parseInt(request.getParameter("id"));

String name = request.getParameter("name");
int age = Integer.parseInt(request.getParameter("age"));
String gender = request.getParameter("gender");
String phone = request.getParameter("phone");
String disease = request.getParameter("disease");
String doctor = request.getParameter("doctor");

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/clinic",
    "root",
    "root"
);

PreparedStatement ps = con.prepareStatement(
"UPDATE patients SET name=?,age=?,gender=?,phone=?,disease=?,doctor=? WHERE id=?"
);

ps.setString(1,name);
ps.setInt(2,age);
ps.setString(3,gender);
ps.setString(4,phone);
ps.setString(5,disease);
ps.setString(6,doctor);
ps.setInt(7,id);

ps.executeUpdate();

con.close();

response.sendRedirect("viewpatient.jsp");
%>
    </body>
</html>
