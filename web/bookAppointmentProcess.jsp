
<%-- 
    Document   : bookAppointmentProcess
    Created on : 27 May 2026
    Author     : Ram
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>

<%

String patientName =
request.getParameter("patientName");

String doctorName =
request.getParameter("doctorName");

String appointmentDate =
request.getParameter("appointmentDate");

String appointmentTime =
request.getParameter("appointmentTime");

String reason =
request.getParameter("reason");

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con =
    DriverManager.getConnection(

        "jdbc:mysql://localhost:3306/clinic",
        "root",
        "root"

    );

    // CHECK SLOT ALREADY BOOKED OR NOT

    PreparedStatement check =
    con.prepareStatement(

    "SELECT * FROM appointments WHERE doctor_name=? AND appointment_date=? AND appointment_time=?"

    );

    check.setString(1, doctorName);
    check.setString(2, appointmentDate);
    check.setString(3, appointmentTime);

    ResultSet rs = check.executeQuery();

    // IF SLOT ALREADY BOOKED

    if(rs.next()){

%>

<!DOCTYPE html>
<html>
<head>

<title>Already Booked</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{

    background:#f4f6f9;
    font-family:Arial;

}

.box{

    width:450px;
    margin:120px auto;
    background:white;
    padding:40px;
    border-radius:15px;
    text-align:center;
    box-shadow:0px 4px 12px rgba(0,0,0,0.1);

}

h2{

    color:red;

}

</style>

</head>

<body>

<div class="box">

<h2>
Slot Already Booked
</h2>

<p>
Please choose another time slot
</p>

<a href="bookAppointment.jsp"
class="btn btn-danger">

Go Back

</a>

</div>

</body>
</html>

<%

    return;

    }

    // INSERT APPOINTMENT

    PreparedStatement ps =
    con.prepareStatement(

    "INSERT INTO appointments(patient_name,doctor_name,appointment_date,appointment_time,reason,status) VALUES(?,?,?,?,?,?)"

    );

    ps.setString(1, patientName);
    ps.setString(2, doctorName);
    ps.setString(3, appointmentDate);
    ps.setString(4, appointmentTime);
    ps.setString(5, reason);
    ps.setString(6, "Confirmed");

    int i = ps.executeUpdate();

    con.close();

    if(i > 0){

        response.sendRedirect(

        "appointmentSuccess.jsp?patientName=" + patientName +

        "&doctorName=" + doctorName +

        "&appointmentDate=" + appointmentDate +

        "&appointmentTime=" + appointmentTime +

        "&reason=" + reason

        );

    }else{

        out.println("Appointment Failed");

    }

}catch(Exception e){

    out.println(e);

}

%>
