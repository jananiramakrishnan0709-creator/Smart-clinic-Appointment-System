<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>View Appointments</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
        }

        body{

            font-family:'Segoe UI',sans-serif;

            background:
            linear-gradient(
            rgba(0,0,0,0.6),
            rgba(0,0,0,0.6)
            ),

            url('https://images.unsplash.com/photo-1516549655169-df83a0774514');

            background-size:cover;
            background-position:center;
            background-attachment:fixed;

            min-height:100vh;

        }

        .container-box{

            margin-top:40px;

            background:rgba(255,255,255,0.95);

            padding:30px;

            border-radius:20px;

            box-shadow:
            0 8px 25px rgba(0,0,0,0.3);

        }

        .title{

            font-size:34px;

            font-weight:bold;

            color:#1e293b;

        }

        .title i{

            color:#2563eb;

            margin-right:10px;

        }

        .btn-book{

            background:#2563eb;

            color:white;

            border:none;

            padding:10px 18px;

            border-radius:10px;

            font-weight:600;

            transition:0.3s;

        }

        .btn-book:hover{

            background:#1d4ed8;

            transform:translateY(-2px);

            color:white;

        }

        .print-btn{

            background:#10b981;

            color:white;

            border:none;

            padding:10px 18px;

            border-radius:10px;

            font-weight:600;

            transition:0.3s;

        }

        .print-btn:hover{

            background:#059669;

            transform:translateY(-2px);

            color:white;

        }

        .table{

            margin-top:20px;

            border-radius:15px;

            overflow:hidden;

            background:white;

        }

        .table thead{

            background:#0f172a;

            color:white;

        }

        .table th{

            padding:15px;

            border:none;

            font-size:15px;

        }

        .table td{

            padding:14px;

            vertical-align:middle;

        }

        .table tbody tr:hover{

            background:#f1f5f9;

        }

    </style>

</head>

<body>

<div class="container container-box">

    <div class="d-flex justify-content-between align-items-center mb-3">

        <h2 class="title">

            <i class="fa fa-calendar-check"></i>

            Appointment Records

        </h2>

        <div>

            <a href="bookAppointment.jsp"
               class="btn btn-book">

               <i class="fa fa-plus"></i>

               Book Appointment

            </a>

            

        </div>

    </div>

    <div class="table-responsive">

    <table class="table table-hover">

        <thead>

        <tr>

            <th>ID</th>
            <th>Patient</th>
            <th>Doctor</th>
            <th>Date</th>
            <th>Time</th>
            <th>Reason</th>

        </tr>

        </thead>

        <tbody>

<%
try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/clinic",
        "root",
        "root"
    );

    Statement st = con.createStatement();

    ResultSet rs =
    st.executeQuery("SELECT * FROM appointments");

    while(rs.next()){

%>

<tr>

    <td><%=rs.getInt("id")%></td>

    <td>
        <strong>
            <%=rs.getString("patient_name")%>
        </strong>
    </td>

    <td><%=rs.getString("doctor_name")%></td>

    <td><%=rs.getString("appointment_date")%></td>

    <td><%=rs.getString("appointment_time")%></td>

    <td><%=rs.getString("reason")%></td>

</tr>

<%
    }

    con.close();

}catch(Exception e){

    out.println(e);

}
%>

        </tbody>

    </table>

    </div>

<div class="text-center mt-4">

    <a href="index.jsp"
       class="btn btn-outline-primary px-4">

       < Back to Home

    </a>

</div>

</div>

</body>
</html>