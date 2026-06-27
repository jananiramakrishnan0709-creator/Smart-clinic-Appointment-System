<%-- 
    Document   : addDoctorProcess
    Created on : 29 May 2026
    Author     : Ram
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Add Doctor Process</title>
</head>

<body>

<%

String doctor_name =
request.getParameter("doctor_name");

String specialization =
request.getParameter("specialization");

String phone =
request.getParameter("phone");

String experience =
request.getParameter("experience");

String available_time =
request.getParameter("available_time");

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con =
    DriverManager.getConnection(

        "jdbc:mysql://localhost:3306/clinic",
        "root",
        "root"

    );

    PreparedStatement ps =
    con.prepareStatement(

    "INSERT INTO doctors(doctor_name,specialization,phone,experience,available_time) VALUES(?,?,?,?,?)"

    );

    ps.setString(1,doctor_name);
    ps.setString(2,specialization);
    ps.setString(3,phone);
    ps.setString(4,experience);
    ps.setString(5,available_time);

    int i = ps.executeUpdate();

    if(i > 0){

        response.sendRedirect("doctorSuccess.jsp");

    }
    else{

        out.println("Doctor not added");

    }

    con.close();

}catch(Exception e){

    out.println(e);

}

%>

</body>
</html>