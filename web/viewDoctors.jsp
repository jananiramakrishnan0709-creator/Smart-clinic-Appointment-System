
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>

    <title>Doctors List</title>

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

            min-height:100vh;

            background:
            linear-gradient(
            rgba(0,0,0,0.55),
            rgba(0,0,0,0.55)
            ),

            url('https://images.unsplash.com/photo-1579684385127-1ef15d508118');

            background-size:cover;
            background-position:center;
            background-attachment:fixed;

        }

        /* MAIN CONTAINER */

        .container-box{

            margin-top:40px;

            background:rgba(255,255,255,0.12);

            backdrop-filter:blur(14px);

            border:1px solid rgba(255,255,255,0.2);

            padding:30px;

            border-radius:25px;

            box-shadow:
            0 8px 32px rgba(0,0,0,0.3);

        }

        /* TITLE */

        h2{

            color:white;

            font-size:34px;

            font-weight:700;

            margin-bottom:25px;

            text-align:center;

        }

        h2 i{

            color:#00d4ff;

            margin-right:10px;

        }

        /* ADD BUTTON */

        .add-btn{

            background:
            linear-gradient(to right,#00b09b,#96c93d);

            color:white;

            border:none;

            padding:12px 22px;

            border-radius:12px;

            font-weight:600;

            text-decoration:none;

            transition:0.3s;

            box-shadow:
            0 5px 15px rgba(0,0,0,0.25);

        }

        .add-btn:hover{

            transform:translateY(-3px);

            color:white;

        }

        /* TABLE */

        .table{

            margin-top:25px;

            border-radius:18px;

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

        /* DELETE BUTTON */

        .delete-btn{

            background:
            linear-gradient(to right,#ff416c,#ff4b2b);

            color:white;

            border:none;

            padding:8px 14px;

            border-radius:10px;

            text-decoration:none;

            font-weight:600;

            transition:0.3s;

        }

        .delete-btn:hover{

            transform:translateY(-2px);

            color:white;

            box-shadow:
            0 5px 15px rgba(255,75,43,0.4);

        }

        /* DASHBOARD BUTTON */

        .dashboard-btn{

            border:none;

            padding:12px 22px;

            border-radius:12px;

            background:
            linear-gradient(to right,#0072ff,#00c6ff);

            color:white;

            text-decoration:none;

            font-weight:600;

            transition:0.3s;

        }

        .dashboard-btn:hover{

            transform:translateY(-3px);

            color:white;

        }

    </style>

</head>

<body>

<div class="container container-box">

    <!-- TITLE -->

    <h2>

        <i class="fa-solid fa-user-doctor"></i>

        Doctors List

    </h2>

    <!-- ADD BUTTON -->

    <a href="addDoctor.jsp"
       class="add-btn">

       <i class="fa-solid fa-plus"></i>

       Add Doctor

    </a>

    <!-- TABLE -->

    <div class="table-responsive">

    <table class="table table-hover">

        <thead>

        <tr>

            <th>ID</th>
            <th>Doctor Name</th>
            <th>Specialization</th>
            <th>Phone</th>
            <th>Experience</th>
            <th>Available Time</th>
            <th>Action</th>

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
    st.executeQuery("SELECT * FROM doctors");

    while(rs.next()){
%>

<tr>

    <td><%=rs.getInt("id")%></td>

    <td>
        <strong>
            <%=rs.getString("doctor_name")%>
        </strong>
    </td>

    <td><%=rs.getString("specialization")%></td>

    <td><%=rs.getString("phone")%></td>

    <td><%=rs.getString("experience")%></td>
  
    <td><%=rs.getString("available_time")%></td>


    <td>
    
        <a href="editDoctor.jsp?id=<%=rs.getInt("id")%>"
           class="btn btn-primary btn-sm">
            <i class="fa fa-pen"></i> Edit</a>
        
        <a href="deleteDoctor.jsp?id=<%=rs.getInt("id")%>"
           class="delete-btn"
           onclick="return confirm('Delete Doctor?')">

           <i class="fa-solid fa-trash"></i>

           Delete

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

    <!-- DASHBOARD BUTTON -->

    <div class="text-center mt-4">

        <a href="dashboard.jsp"
           class="dashboard-btn">

           <i class="fa-solid fa-house"></i>

           Go to Dashboard

        </a>

    </div>

</div>

</body>
</html>

