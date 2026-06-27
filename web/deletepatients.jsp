<%-- 
    Document   : deletepatients
    Created on : 26 May 2026, 10:19:56 am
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

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/clinic",
    "root",
    "root"
);

PreparedStatement ps =
con.prepareStatement("DELETE FROM patients WHERE id=?");

ps.setInt(1,id);

ps.executeUpdate();

con.close();

response.sendRedirect("viewpatient.jsp");
%>
    </body>
</html>
