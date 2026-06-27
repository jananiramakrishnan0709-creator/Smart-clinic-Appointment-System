<%-- 
    Document   : logout
    Created on : 27 May 2026, 11:07:12 am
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
        <%
    session.invalidate();

    response.sendRedirect("adminlogin.jsp");
%>
    </body>
</html>
