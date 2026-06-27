```jsp id="q8m4zn"
<%@ page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Add Doctor</title>

    <!-- Bootstrap -->

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->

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

            display:flex;
            justify-content:center;
            align-items:center;

            font-family:'Segoe UI',sans-serif;

            background:
            linear-gradient(rgba(0,0,0,0.6),
            rgba(0,0,0,0.6)),

            url('https://images.unsplash.com/photo-1579684385127-1ef15d508118?q=80&w=1400&auto=format&fit=crop');

            background-size:cover;
            background-position:center;
        }

        .box{

            width:550px;

            padding:40px;

            border-radius:25px;

            background:rgba(255,255,255,0.15);

            backdrop-filter:blur(14px);

            box-shadow:0 8px 25px rgba(0,0,0,0.35);

            color:white;
        }

        .title{

            text-align:center;

            margin-bottom:30px;
        }

        .title h2{

            font-size:34px;

            font-weight:700;
        }

        .title p{

            opacity:0.8;

            font-size:15px;
        }

        label{

            margin-bottom:8px;

            font-weight:500;
        }

        .form-control{

            height:50px;

            border:none;

            border-radius:14px;

            margin-bottom:18px;

            background:rgba(255,255,255,0.92);
        }

        .form-control:focus{

            box-shadow:none;

            border:2px solid #38bdf8;
        }

        .btn-save{

            width:100%;

            height:52px;

            border:none;

            border-radius:14px;

            background:linear-gradient(135deg,#00c6ff,#0072ff);

            color:white;

            font-size:18px;

            font-weight:600;

            transition:0.3s;
        }

        .btn-save:hover{

            transform:translateY(-2px);

            background:linear-gradient(135deg,#0072ff,#00c6ff);
        }

        .icon{

            margin-right:8px;
        }

    </style>

</head>

<body>

<div class="box">

    <div class="title">

        <h2>

            <i class="fa-solid fa-user-doctor"></i>

            Add Doctor

        </h2>

        <p>

            Smart Clinic Management System

        </p>

    </div>

    <form action="addDoctorProcess.jsp"
          method="post">

        <!-- Doctor Name -->

        <div class="mb-3">

            <label>Doctor Name</label>

            <input type="text"
                   name="doctor_name"
                   class="form-control"
                   placeholder="Enter Doctor Name"
                   required>

        </div>

        <!-- Specialization -->

        <div class="mb-3">

            <label>Specialization</label>

            <input type="text"
                   name="specialization"
                   class="form-control"
                   placeholder="Enter Specialization"
                   required>

        </div>

        <!-- Phone -->

        <div class="mb-3">

            <label>Phone Number</label>

            <input type="text"
                   name="phone"
                   class="form-control"
                   placeholder="Enter Phone Number"
                   required>

        </div>

        <!-- Experience -->

        <div class="mb-4">

            <label>Experience</label>

            <input type="text"
                   name="experience"
                   class="form-control"
                   placeholder="Enter Experience"
                   required>

        </div>
        
        <div class="mb-4">

    <label>Available Time</label>

    <input type="text"
           name="available_time"
           class="form-control"
           placeholder="10 AM - 2 PM"
           required>

</div>

        <!-- Button -->

        <button class="btn-save">

            <i class="fa-solid fa-floppy-disk"></i>

            Save Doctor

        </button>

    </form>

</div>

</body>
</html>
