<%@ page import="java.sql.*" %>

<%
    // Admin session check
    if(session.getAttribute("admin") == null){
        response.sendRedirect("adminlogin.jsp");
    }
%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Admin Appointment Management</title>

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
            rgba(15,23,42,0.85),
            rgba(30,41,59,0.85)
            ),

            url('https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?q=80&w=1400&auto=format&fit=crop');

            background-size:cover;
            background-position:center;
            background-attachment:fixed;

            padding:40px;
        }

        .main-box{

            background:rgba(255,255,255,0.12);

            backdrop-filter:blur(14px);

            border:1px solid rgba(255,255,255,0.15);

            border-radius:28px;

            padding:35px;

            box-shadow:
            0 10px 35px rgba(0,0,0,0.4);
        }

        /* Header */

        .header{

            display:flex;

            justify-content:space-between;

            align-items:center;

            margin-bottom:30px;

            flex-wrap:wrap;

            gap:15px;
        }

        .header h2{

            color:white;

            font-size:38px;

            font-weight:700;
        }

        .header h2 i{

            color:#38bdf8;

            margin-right:10px;
        }

        /* Top Buttons */

        .top-buttons{

            display:flex;

            gap:12px;

            flex-wrap:wrap;
        }

        .dashboard-btn{

            background:#ffffff;

            color:#0f172a;

            border:none;

            padding:12px 22px;

            border-radius:12px;

            font-weight:600;

            text-decoration:none;

            transition:0.3s;
        }

        .dashboard-btn:hover{

            background:#e2e8f0;

            transform:translateY(-2px);

            color:#0f172a;
        }

        .book-btn{

            background:linear-gradient(
            135deg,
            #10b981,
            #059669
            );

            color:white;

            padding:12px 22px;

            border-radius:12px;

            font-weight:600;

            text-decoration:none;

            transition:0.3s;
        }

        .book-btn:hover{

            transform:translateY(-2px);

            color:white;

            box-shadow:
            0 6px 15px rgba(16,185,129,0.4);
        }

        .print-btn{

            background:linear-gradient(
            135deg,
            #3b82f6,
            #2563eb
            );

            color:white;

            border:none;

            padding:12px 22px;

            border-radius:12px;

            font-weight:600;

            transition:0.3s;
        }

        .print-btn:hover{

            transform:translateY(-2px);

            box-shadow:
            0 6px 15px rgba(59,130,246,0.4);

            color:white;
        }

        /* Table */

        .table-box{

            overflow-x:auto;
        }

        .table{

            background:white;

            border-radius:18px;

            overflow:hidden;

            margin:0;
        }

        .table thead{

            background:linear-gradient(
            135deg,
            #2563eb,
            #1d4ed8
            );

            color:white;
        }

        .table th{

            padding:18px;

            font-size:15px;

            border:none;

            text-align:center;
        }

        .table td{

            padding:16px;

            vertical-align:middle;

            text-align:center;

            border-color:#e2e8f0;
        }

        .table tbody tr{

            transition:0.3s;
        }

        .table tbody tr:hover{

            background:#f8fafc;

            transform:scale(1.005);
        }

        /* Status Badge */

        .badge{

            padding:9px 16px;

            border-radius:25px;

            font-size:13px;

            font-weight:600;

            letter-spacing:0.5px;
        }

        /* Edit Button */

        .btn-edit{

            background:linear-gradient(
            135deg,
            #f59e0b,
            #d97706
            );

            color:white;

            border:none;

            padding:9px 14px;

            border-radius:10px;

            font-size:14px;

            font-weight:600;

            transition:0.3s;
        }

        .btn-edit:hover{

            transform:translateY(-2px);

            box-shadow:
            0 6px 15px rgba(245,158,11,0.4);

            color:white;
        }

        /* Footer */

        .footer-text{

            text-align:center;

            color:#e2e8f0;

            margin-top:25px;

            font-size:14px;
        }

        @media print{

            .no-print{
                display:none;
            }

            body{
                background:white;
                padding:0;
            }

            .main-box{
                background:white;
                box-shadow:none;
                border:none;
            }
        }

    </style>

</head>

<body>

<div class="container">

    <div class="main-box">

        <!-- Header -->

        <div class="header">

            <h2>

                <i class="fa-solid fa-calendar-check"></i>

                Appointment Management

            </h2>

            <div class="top-buttons no-print">

               

                <button onclick="window.print()"
                        class="print-btn">

                    <i class="fa-solid fa-print"></i>

                    Print

                </button>

                <a href="dashboard.jsp"
                   class="dashboard-btn">

                   <i class="fa-solid fa-arrow-left"></i>

                   Dashboard

                </a>

            </div>

        </div>

        <!-- Table -->

        <div class="table-box">

        <table class="table table-hover align-middle">

            <thead>

            <tr>

                <th>ID</th>
                <th>Patient</th>
                <th>Doctor</th>
                <th>Date</th>
                <th>Time</th>
                <th>Reason</th>
                <th>Status</th>
                <th>Action</th>

            </tr>

            </thead>

            <tbody>

<%
try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con =
    DriverManager.getConnection(

        "jdbc:mysql://localhost:3306/clinic",
        "root",
        "root"
    );

    Statement st = con.createStatement();

    ResultSet rs =
    st.executeQuery("SELECT * FROM appointments");

    while(rs.next()){

        String status =
        rs.getString("status");

        String color = "bg-warning";

        if(status != null){

            if(status.equals("Confirmed")){
                color = "bg-success";
            }
            else if(status.equals("Completed")){
                color = "bg-primary";
            }
            else if(status.equals("Cancelled")){
                color = "bg-danger";
            }
        }

%>

<tr>

    <td>
        <%=rs.getInt("id")%>
    </td>

    <td>
        <strong>
            <%=rs.getString("patient_name")%>
        </strong>
    </td>

    <td>
        <%=rs.getString("doctor_name")%>
    </td>

    <td>
        <%=rs.getString("appointment_date")%>
    </td>

    <td>
        <%=rs.getString("appointment_time")%>
    </td>

    <td>
        <%=rs.getString("reason")%>
    </td>

    <td>

        <span class="badge <%=color%>">

            <%=status%>

        </span>

    </td>

    <td>

        <a href="update.jsp?id=<%=rs.getInt("id")%>"
           class="btn btn-edit btn-sm">

           <i class="fa-solid fa-pen"></i>

           Edit Status

        </a>

    </td>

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

        <div class="footer-text">

            © 2026 Smart Clinic Appointment System

        </div>

    </div>

</div>

</body>
</html>