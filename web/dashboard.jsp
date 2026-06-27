
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    // Session Security
    if(session.getAttribute("admin") == null){
        response.sendRedirect("adminlogin.jsp");
    }
%>

<!DOCTYPE html>
<html>
<head>

    <title>Admin Dashboard - Smart Clinic</title>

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

            min-height:100vh;

        }

        /* SIDEBAR */

        .sidebar{

            width:260px;

            height:100vh;

            position:fixed;

            left:0;
            top:0;

            background:rgba(15,23,42,0.88);

            backdrop-filter:blur(10px);

            padding-top:30px;

            box-shadow:
            4px 0 15px rgba(0,0,0,0.3);

        }

        .sidebar h2{

            text-align:center;

            color:white;

            font-weight:700;

            margin-bottom:40px;

            font-size:28px;

        }

        .sidebar a{

            display:flex;

            align-items:center;

            gap:12px;

            color:#dbeafe;

            text-decoration:none;

            padding:16px 28px;

            margin:8px 14px;

            border-radius:14px;

            transition:0.3s;

            font-size:16px;

            font-weight:500;

        }

        .sidebar a:hover{

            background:
            linear-gradient(to right,#2563eb,#38bdf8);

            color:white;

            transform:translateX(6px);

        }

        /* MAIN AREA */

        .main{

            margin-left:280px;

            padding:30px;

        }

        /* TOPBAR */

        .topbar{

            background:rgba(255,255,255,0.12);

            backdrop-filter:blur(12px);

            border:1px solid rgba(255,255,255,0.2);

            padding:18px 28px;

            border-radius:22px;

            display:flex;

            justify-content:space-between;

            align-items:center;

            margin-bottom:35px;

            box-shadow:
            0 8px 25px rgba(0,0,0,0.25);

        }

        .welcome{

            color:white;

            font-size:20px;

            font-weight:600;

        }

        .logout-btn{

            background:
            linear-gradient(to right,#ff416c,#ff4b2b);

            color:white;

            padding:12px 22px;

            border-radius:12px;

            text-decoration:none;

            font-weight:600;

            transition:0.3s;

        }

        .logout-btn:hover{

            transform:translateY(-3px);

            color:white;

            box-shadow:
            0 5px 15px rgba(255,75,43,0.4);

        }

        /* DASHBOARD CARDS */

        .card-box{

            background:rgba(255,255,255,0.13);

            backdrop-filter:blur(14px);

            border:1px solid rgba(255,255,255,0.2);

            border-radius:25px;

            padding:35px;

            text-align:center;

            transition:0.3s;

            height:100%;

            box-shadow:
            0 8px 25px rgba(0,0,0,0.25);

        }

        .card-box:hover{

            transform:translateY(-8px);

        }

        /* ICON */

        .icon-circle{

            width:85px;

            height:85px;

            border-radius:50%;

            display:flex;

            justify-content:center;

            align-items:center;

            margin:auto;

            margin-bottom:22px;

            font-size:34px;

            color:white;

        }

        .patients{

            background:
            linear-gradient(to right,#36d1dc,#5b86e5);

        }

        .appointments{

            background:
            linear-gradient(to right,#11998e,#38ef7d);

        }

        .doctors{

            background:
            linear-gradient(to right,#8e2de2,#4a00e0);

        }

        /* TEXT */

        .card-title{

            color:white;

            font-size:25px;

            font-weight:700;

            margin-bottom:12px;

        }

        .card-box p{

            color:#e2e8f0;

            font-size:15px;

            line-height:1.6;

        }

    </style>

</head>

<body>

<!-- SIDEBAR -->

<div class="sidebar">

    <h2>

        🏥 Smart Clinic

    </h2>

    <a href="dashboard.jsp">

        <i class="fa fa-house"></i>

        Dashboard

    </a>

    <a href="viewpatient.jsp">

        <i class="fa fa-users"></i>

        Patients

    </a>

    <a href="adminAppointments.jsp">

        <i class="fa fa-calendar-check"></i>

        Appointments

    </a>

    <a href="viewDoctors.jsp">

        <i class="fa fa-user-doctor"></i>

        Doctors

    </a>

    <a href="reports.jsp">

        <i class="fa fa-chart-column"></i>

        Reports

    </a>

    <a href="logout.jsp">

        <i class="fa fa-right-from-bracket"></i>

        Logout

    </a>

</div>

<!-- MAIN CONTENT -->

<div class="main">

    <!-- TOPBAR -->

    <div class="topbar">

        <div class="welcome">

            👋 Welcome Admin :
            <%= session.getAttribute("admin") %>

        </div>

        <a href="logout.jsp"
           class="logout-btn">

           <i class="fa fa-power-off"></i>

           Logout

        </a>

    </div>

    <!-- DASHBOARD CARDS -->

    <div class="row g-4">

        <!-- PATIENTS -->

        <div class="col-md-4">

            <div class="card-box">

                <div class="icon-circle patients">

                    <i class="fa fa-users"></i>

                </div>

                <h4 class="card-title">

                    Patients

                </h4>

                <p>

                    Manage all registered patient records efficiently.

                </p>

            </div>

        </div>

        <!-- APPOINTMENTS -->

        <div class="col-md-4">

            <div class="card-box">

                <div class="icon-circle appointments">

                    <i class="fa fa-calendar-check"></i>

                </div>

                <h4 class="card-title">

                    Appointments

                </h4>

                <p>

                    View and manage appointment schedules easily.

                </p>

            </div>

        </div>

        <!-- DOCTORS -->

        <div class="col-md-4">

            <div class="card-box">

                <div class="icon-circle doctors">

                    <i class="fa fa-user-doctor"></i>

                </div>

                <h4 class="card-title">

                    Doctors

                </h4>

                <p>

                    Handle doctor details and specializations professionally.

                </p>

            </div>

        </div>

    </div>

</div>

</body>
</html>
