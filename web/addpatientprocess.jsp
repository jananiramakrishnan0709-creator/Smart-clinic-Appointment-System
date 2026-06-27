<%-- 
    Document   : addpatientprocess
    Created on : 25 May 2026, 3:42:01 pm
    Author     : Ram
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
       



<%
String name = request.getParameter("name");
int age = Integer.parseInt(request.getParameter("age"));
String gender = request.getParameter("gender");
String phone = request.getParameter("phone");
String disease = request.getParameter("disease");
String doctor = request.getParameter("doctor");

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/clinic",
        "root",
        "root"
    );

    PreparedStatement ps = con.prepareStatement(
        "INSERT INTO patients(name,age,gender,phone,disease,doctor) VALUES(?,?,?,?,?,?)"
    );

    ps.setString(1,name);
    ps.setInt(2,age);
    ps.setString(3,gender);
    ps.setString(4,phone);
    ps.setString(5,disease);
    ps.setString(6,doctor);

    ps.executeUpdate();

    con.close();

    response.sendRedirect("success.jsp");

}catch(Exception e){
    out.println(e);
}
%>
    </body>
</html>
