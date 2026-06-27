
<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Patient Registration</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
        }

        body{
            font-family:'Segoe UI',sans-serif;
            min-height:100vh;
            display:flex;
            justify-content:center;
            align-items:center;

            background:
            linear-gradient(rgba(0,0,0,0.55),
            rgba(0,0,0,0.55)),

            url('https://images.unsplash.com/photo-1586773860418-d37222d8fce3?q=80&w=1400&auto=format&fit=crop');

            background-size:cover;
            background-position:center;
        }

        .register-box{

            width:600px;
            padding:40px;

            background:rgba(255,255,255,0.15);

            backdrop-filter:blur(12px);

            border-radius:25px;

            box-shadow:0 8px 25px rgba(0,0,0,0.3);

            color:white;
        }

        h2{

            text-align:center;
            margin-bottom:30px;
            font-weight:700;
            font-size:32px;
        }

        label{

            margin-bottom:8px;
            font-weight:500;
        }

        .form-control{

            height:48px;
            border-radius:12px;
            border:none;
            margin-bottom:15px;
        }

        .form-control:focus{

            box-shadow:none;
            border:2px solid #4facfe;
        }

        .btn-register{

            width:100%;
            height:50px;

            border:none;

            border-radius:12px;

            background:linear-gradient(135deg,#4facfe,#00f2fe);

            color:white;

            font-size:18px;
            font-weight:600;

            transition:0.3s;
        }

        .btn-register:hover{

            transform:translateY(-2px);

            background:linear-gradient(135deg,#00c6fb,#005bea);
        }

    </style>

</head>

<body>

<div class="register-box">

    <h2>🏥 Patient Registration</h2>

    <form action="patientRegisterProcess.jsp" method="post">

        <div class="mb-3">

            <label>Patient Name</label>

            <input type="text"
                   name="name"
                   class="form-control"
                   required>

        </div>

        <div class="mb-3">

            <label>Age</label>

            <input type="number"
                   name="age"
                   class="form-control"
                   required>

        </div>

        <div class="mb-3">

            <label>Gender</label>

            <select name="gender"
                    class="form-control">

                <option>Male</option>
                <option>Female</option>
                <option>Other</option>

            </select>

        </div>

        <div class="mb-3">

            <label>Phone Number</label>

            <input type="text"
                   name="phone"
                   class="form-control"
                   required>

        </div>

        <div class="mb-3">

            <label>Disease</label>

            <input type="text"
                   name="disease"
                   class="form-control"
                   required>

        </div>

        <div class="mb-4">

            <label>Doctor Name</label>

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

    out.println(e);

}
%>

            </select>

        </div>

        <button type="submit"
                class="btn-register">

            Register Patient

        </button>

    </form>

</div>

</body>
</html>
