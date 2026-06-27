<!DOCTYPE html>
<html>
<head>

    <title>Success</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>

        body{
            background:#f4f6f9;
            font-family:Arial;
        }

        .success-box{
            width:450px;
            margin:120px auto;
            background:white;
            padding:40px;
            text-align:center;
            border-radius:15px;
            box-shadow:0px 4px 12px rgba(0,0,0,0.1);
        }

        .success-icon{
            font-size:70px;
            color:#28a745;
            margin-bottom:20px;
        }

        h2{
            color:#28a745;
            margin-bottom:15px;
        }

        p{
            color:gray;
            margin-bottom:25px;
        }

    </style>

    <!-- Auto Redirect -->
    <meta http-equiv="refresh"
          content="3;url=viewpatient.jsp">

</head>

<body>

<div class="success-box">

    <i class="fa fa-circle-check success-icon"></i>

    <h2>
        Patient Registered Successfully
    </h2>

    <p>
        Redirecting to Patients Page...
    </p>

    <a href="viewpatient.jsp"
       class="btn btn-success">

       Go Now

    </a>

</div>

</body>
</html>