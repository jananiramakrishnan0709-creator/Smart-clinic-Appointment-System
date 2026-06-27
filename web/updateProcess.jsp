<%-- 
    Document   : updateProcess
    Created on : 29 May 2026, 1:24:16 pm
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
String status = request.getParameter("status");

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/clinic",
    "root",
    "root"
);

PreparedStatement ps = con.prepareStatement(
"UPDATE appointments SET status=? WHERE id=?"
);

ps.setString(1,status);
ps.setInt(2,id);

ps.executeUpdate();

con.close();

response.sendRedirect("statusSuccess.jsp");
%>
    </body>
</html>
