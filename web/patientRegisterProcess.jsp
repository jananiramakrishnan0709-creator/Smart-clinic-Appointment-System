<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>

<%
String name = request.getParameter("name");

int age = Integer.parseInt(
    request.getParameter("age")
);

String gender = request.getParameter("gender");

String phone = request.getParameter("phone");

String disease = request.getParameter("disease");

String doctor = request.getParameter("doctor");

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/clinic",
        "root",
        "root"
    );

    PreparedStatement ps = con.prepareStatement(

        "INSERT INTO patients(name,age,gender,phone,disease,doctor) VALUES(?,?,?,?,?,?)"

    );

    ps.setString(1,name);
    ps.setInt(2,age);
    ps.setString(3,gender);
    ps.setString(4,phone);
    ps.setString(5,disease);
    ps.setString(6,doctor);

    int i = ps.executeUpdate();

    con.close();

    if(i > 0){

%>

<!DOCTYPE html>

<html>
<head>

<meta charset="UTF-8">

<title>Success</title>

<meta http-equiv="refresh"
      content="2;url=index.jsp">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
      rel="stylesheet">

<style>

    body{

        height:100vh;

        display:flex;

        justify-content:center;

        align-items:center;

        background:#f4f6f9;

        font-family:Arial;
    }

    .success-box{

        background:white;

        padding:45px;

        border-radius:20px;

        text-align:center;

        box-shadow:0 4px 15px rgba(0,0,0,0.1);
    }

    .tick{

        font-size:75px;

        color:#198754;
    }

    h2{

        margin-top:15px;

        color:#198754;

        font-weight:bold;
    }

    p{

        color:#555;
    }

</style>

</head>

<body>

<div class="success-box">


<div class="tick">
    ✔
</div>

<h2>
    Patient Registered Successfully
</h2>

<p>
    Redirecting to Home Page...
</p>


</div>

</body>
</html>

<%
}else{

        out.println("Registration Failed");

    }

}catch(Exception e){

    out.println(e);

}


%>
