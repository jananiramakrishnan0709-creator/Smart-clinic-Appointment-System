```jsp id="h7m2qp"
<%@ page import="java.sql.*" %>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Add Patient</title>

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

            display:flex;
            justify-content:center;
            align-items:center;

            font-family:'Segoe UI',sans-serif;

            background:
            linear-gradient(rgba(0,0,0,0.55),
            rgba(0,0,0,0.55)),

            url('https://images.unsplash.com/photo-1586773860418-d37222d8fce3?q=80&w=1400&auto=format&fit=crop');

            background-size:cover;
            background-position:center;
        }

        .box{

            width:550px;

            padding:40px;

            border-radius:22px;

            background:rgba(255,255,255,0.15);

            backdrop-filter:blur(12px);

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

    </style>

</head>

<body>

<div class="box">

    <div class="title">

        <h2>
            <i class="fa-solid fa-user-plus"></i>
            Add Patient
        </h2>

        <p>
            Smart Clinic Management System
        </p>

    </div>

    <form action="addpatientprocess.jsp"
          method="post">

        <!-- Patient Name -->

        <input type="text"
               name="name"
               class="form-control"
               placeholder="Patient Name"
               required>

        <!-- Age -->

        <input type="number"
               name="age"
               class="form-control"
               placeholder="Age"
               required>

        <!-- Gender -->

        <select name="gender"
                class="form-control">

            <option>Male</option>
            <option>Female</option>
            <option>Other</option>

        </select>

        <!-- Phone -->

        <input type="text"
               name="phone"
               class="form-control"
               placeholder="Phone Number"
               required>

        <!-- Disease -->

        <input type="text"
               name="disease"
               class="form-control"
               placeholder="Disease"
               required>

        <!-- Doctor Dropdown -->

        <select name="doctor"
                class="form-control"
                required>

            <option value="">Select Doctor</option>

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
    st.executeQuery("SELECT * FROM doctors");

    while(rs.next()){

%>

            <option>

                <%=rs.getString("doctor_name")%>

            </option>

<%
    }

    con.close();

}catch(Exception e){

    out.println(
    "<option>Error Loading Doctors</option>"
    );

}
%>

        </select>

        <!-- Button -->

        <button class="btn-save">

            <i class="fa-solid fa-floppy-disk"></i>

            Save Patient

        </button>

    </form>

</div>

</body>
</html>
```
