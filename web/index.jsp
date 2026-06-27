
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <title>Smart Clinic System</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:'Poppins',sans-serif;
        }

        body{

            height:100vh;

            display:flex;

            justify-content:center;

            align-items:center;

            background:
            linear-gradient(
            rgba(0,0,0,0.55),
            rgba(0,0,0,0.55)
            ),

            url('https://images.unsplash.com/photo-1587351021759-3e566b6af7cc');

            background-size:cover;
            background-position:center;
            background-attachment:fixed;

        }

        /* MAIN CARD */

        .main-card{

            width:700px;

            padding:50px;

            border-radius:30px;

            background:rgba(255,255,255,0.12);

            backdrop-filter:blur(14px);

            border:1px solid rgba(255,255,255,0.2);

            box-shadow:
            0 8px 32px rgba(0,0,0,0.35);

            text-align:center;

        }

        /* TITLE */

        .main-card h1{

            color:white;

            font-size:42px;

            font-weight:700;

            margin-bottom:10px;

        }

        .main-card h1 i{

            color:#00d4ff;

            margin-right:12px;

        }

        .main-card p{

            color:#f1f1f1;

            font-size:18px;

            margin-bottom:35px;

        }

        /* BUTTONS */

        .menu-btn{

            width:280px;

            padding:16px;

            margin:12px auto;

            border:none;

            border-radius:16px;

            display:flex;

            align-items:center;

            justify-content:center;

            gap:12px;

            text-decoration:none;

            color:white;

            font-size:18px;

            font-weight:600;

            transition:0.3s;

            box-shadow:
            0 5px 15px rgba(0,0,0,0.25);

        }

        .menu-btn:hover{

            transform:translateY(-4px) scale(1.02);

            color:white;

        }

        /* INDIVIDUAL BUTTON COLORS */

        .admin-btn{

            background:
            linear-gradient(to right,#0072ff,#00c6ff);

        }

        .patient-btn{

            background:
            linear-gradient(to right,#11998e,#38ef7d);

        }

        .appointment-btn{

            background:
            linear-gradient(to right,#f7971e,#ffd200);

            color:#222;

        }

        .view-btn{

            background:
            linear-gradient(to right,#8e2de2,#4a00e0);

        }

        /* FOOTER */

        .footer{

            margin-top:35px;

            color:#f1f1f1;

            font-size:14px;

            letter-spacing:1px;

        }

        hr{

            border:1px solid rgba(255,255,255,0.2);

            margin-bottom:30px;

        }

    </style>

</head>

<body>

<div class="main-card">

    <h1>

        <i class="fa-solid fa-hospital"></i>

        Smart Clinic System

    </h1>

    <p>

        Manage Patients, Doctors & Appointments Efficiently

    </p>

    <hr>

    <!-- Admin Login -->

    <a href="adminlogin.jsp"
       class="menu-btn admin-btn">

       <i class="fa-solid fa-user-shield"></i>

       Admin Login

    </a>

    <!-- Patient Register -->

    <a href="patientRegister.jsp"
       class="menu-btn patient-btn">

       <i class="fa-solid fa-user-plus"></i>

       Patient Register

    </a>

    <!-- Book Appointment -->

    <a href="bookAppointment.jsp"
       class="menu-btn appointment-btn">

       <i class="fa-solid fa-calendar-check"></i>

       Book Appointment

    </a>

    <!-- View Appointment -->

    <a href="viewAppointments.jsp"
       class="menu-btn view-btn">

       <i class="fa-solid fa-list"></i>

       View Appointments

    </a>

    <div class="footer">

        © 2026 Smart Clinic Management System

    </div>

</div>

</body>
</html>
