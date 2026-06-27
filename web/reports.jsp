
<%@ page import="java.sql.*" %>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>

<%

int totalPatients = 0;
int totalDoctors = 0;
int totalAppointments = 0;
int malePatients = 0;
int femalePatients = 0;

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/clinic",
        "root",
        "root"
    );

    Statement st = con.createStatement();

    ResultSet rs1 =
    st.executeQuery("SELECT COUNT(*) FROM patients");

    if(rs1.next()){
        totalPatients = rs1.getInt(1);
    }

    ResultSet rs2 =
    st.executeQuery("SELECT COUNT(*) FROM doctors");

    if(rs2.next()){
        totalDoctors = rs2.getInt(1);
    }

    ResultSet rs3 =
    st.executeQuery("SELECT COUNT(*) FROM appointments");

    if(rs3.next()){
        totalAppointments = rs3.getInt(1);
    }

    ResultSet rs4 =
    st.executeQuery(
    "SELECT COUNT(*) FROM patients WHERE gender='Male'"
    );

    if(rs4.next()){
        malePatients = rs4.getInt(1);
    }

    ResultSet rs5 =
    st.executeQuery(
    "SELECT COUNT(*) FROM patients WHERE gender='Female'"
    );

    if(rs5.next()){
        femalePatients = rs5.getInt(1);
    }

    con.close();

}catch(Exception e){

    out.println(e);

}
%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Reports</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{

    min-height:100vh;

    font-family:'Poppins',sans-serif;

    background:
    linear-gradient(
    rgba(0,0,0,0.65),
    rgba(0,0,0,0.65)
    ),

    url('https://images.unsplash.com/photo-1586773860418-d37222d8fce3');

    background-size:cover;
    background-position:center;
    background-attachment:fixed;

}

/* MAIN CONTAINER */

.container-box{

    padding:40px;

}

/* TITLE */

.main-title{

    text-align:center;

    color:white;

    font-size:42px;

    font-weight:700;

    margin-bottom:45px;

    letter-spacing:1px;

}

/* REPORT CARDS */

.report-card{

    border-radius:24px;

    padding:35px;

    text-align:center;

    color:white;

    position:relative;

    overflow:hidden;

    transition:0.3s;

    backdrop-filter:blur(10px);

    box-shadow:
    0 8px 25px rgba(0,0,0,0.3);

}

.report-card:hover{

    transform:translateY(-8px);

}

.report-card i{

    font-size:42px;

    margin-bottom:15px;

}

.report-card h2{

    font-size:48px;

    font-weight:700;

    margin-bottom:10px;

}

.report-card p{

    font-size:18px;

    letter-spacing:1px;

}

/* CARD COLORS */

.patients{

    background:
    linear-gradient(to right,#36d1dc,#5b86e5);

}

.doctors{

    background:
    linear-gradient(to right,#11998e,#38ef7d);

}

.appointments{

    background:
    linear-gradient(to right,#fc466b,#3f5efb);

}

.male{

    background:
    linear-gradient(to right,#141e30,#243b55);

}

.female{

    background:
    linear-gradient(to right,#f7971e,#ffd200);

    color:#222;

}

/* TABLE SECTION */

.table-section{

    margin-top:55px;

    background:rgba(255,255,255,0.12);

    backdrop-filter:blur(14px);

    border-radius:24px;

    padding:30px;

    box-shadow:
    0 8px 25px rgba(0,0,0,0.25);

}

.table-title{

    color:white;

    font-size:30px;

    font-weight:700;

    margin-bottom:25px;

}

/* TABLE */

.table{

    overflow:hidden;

    border-radius:16px;

    background:white;

}

.table thead{

    background:#0f172a;

    color:white;

}

.table th{

    padding:16px;

    border:none;

}

.table td{

    padding:14px;

    vertical-align:middle;

}

.table tbody tr:hover{

    background:#f1f5f9;

}

/* BUTTON */

.back-btn{

    margin-top:35px;

    background:
    linear-gradient(to right,#0072ff,#00c6ff);

    border:none;

    padding:14px 28px;

    border-radius:14px;

    color:white;

    text-decoration:none;

    font-size:17px;

    font-weight:600;

    transition:0.3s;

    display:inline-block;

}

.back-btn:hover{

    transform:translateY(-4px);

    color:white;

}

</style>

</head>

<body>

<div class="container container-box">

    <!-- TITLE -->

    <h1 class="main-title">

        <i class="fa-solid fa-chart-line"></i>

        Smart Clinic Reports

    </h1>

    <!-- REPORT CARDS -->

    <div class="row g-4">

        <!-- TOTAL PATIENTS -->

        <div class="col-md-4">

            <div class="report-card patients">

                <i class="fa-solid fa-users"></i>

                <h2>

                    <%=totalPatients%>

                </h2>

                <p>

                    Total Patients

                </p>

            </div>

        </div>

        <!-- TOTAL DOCTORS -->

        <div class="col-md-4">

            <div class="report-card doctors">

                <i class="fa-solid fa-user-doctor"></i>

                <h2>

                    <%=totalDoctors%>

                </h2>

                <p>

                    Total Doctors

                </p>

            </div>

        </div>

        <!-- TOTAL APPOINTMENTS -->

        <div class="col-md-4">

            <div class="report-card appointments">

                <i class="fa-solid fa-calendar-check"></i>

                <h2>

                    <%=totalAppointments%>

                </h2>

                <p>

                    Total Appointments

                </p>

            </div>

        </div>

        <!-- MALE -->

        <div class="col-md-6">

            <div class="report-card male">

                <i class="fa-solid fa-mars"></i>

                <h2>

                    <%=malePatients%>

                </h2>

                <p>

                    Male Patients

                </p>

            </div>

        </div>

        <!-- FEMALE -->

        <div class="col-md-6">

            <div class="report-card female">

                <i class="fa-solid fa-venus"></i>

                <h2>

                    <%=femalePatients%>

                </h2>

                <p>

                    Female Patients

                </p>

            </div>

        </div>

    </div>

    <!-- DOCTOR REPORT -->

    <div class="table-section">

        <h3 class="table-title">

            👨‍⚕ Doctor Wise Patient Report

        </h3>

        <table class="table table-hover">

            <thead>

            <tr>

                <th>Doctor Name</th>
                <th>Total Patients</th>

            </tr>

            </thead>

            <tbody>

<%

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con =
DriverManager.getConnection(
"jdbc:mysql://localhost:3306/clinic",
"root",
"root"
);

Statement st2 = con.createStatement();

ResultSet doctorReport =
st2.executeQuery(

"SELECT doctor, COUNT(*) AS total FROM patients GROUP BY doctor"

);

while(doctorReport.next()){

%>

<tr>

    <td>

        <strong>

        <%=doctorReport.getString("doctor")%>

        </strong>

    </td>

    <td>

        <%=doctorReport.getInt("total")%>

    </td>

</tr>

<%
}
%>

            </tbody>

        </table>

    </div>

    <!-- BACK BUTTON -->

    <div class="text-center">

        <a href="dashboard.jsp"
           class="back-btn">

           <i class="fa-solid fa-house"></i>

           Back to Dashboard

        </a>

    </div>

</div>

</body>
</html>
