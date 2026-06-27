<%@ page import="java.sql.*" %>

<%

int id = Integer.parseInt(request.getParameter("id"));

String doctorName = "";
String specialization = "";
String phone = "";
String experience = "";
String availableTime = "";

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con =
DriverManager.getConnection(
"jdbc:mysql://localhost:3306/clinic",
"root",
"root"
);

PreparedStatement ps =
con.prepareStatement(
"SELECT * FROM doctors WHERE id=?"
);

ps.setInt(1,id);

ResultSet rs = ps.executeQuery();

if(rs.next()){

    doctorName = rs.getString("doctor_name");
    specialization = rs.getString("specialization");
    phone = rs.getString("phone");
    experience = rs.getString("experience");
    availableTime = rs.getString("available_time");

}

con.close();

}catch(Exception e){

out.println(e);

}
%>

<!DOCTYPE html>

<html>
<head>

<meta charset="UTF-8">

<title>Edit Doctor</title>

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

    font-family:'Poppins',sans-serif;

    background:
    linear-gradient(
    rgba(15,23,42,0.82),
    rgba(30,41,59,0.82)
    ),

    url('https://images.unsplash.com/photo-1587351021759-3e566b6af7cc?q=80&w=1400&auto=format&fit=crop');

    background-size:cover;
    background-position:center;
    background-attachment:fixed;

    padding:30px;
}

.main-box{

    width:520px;

    background:rgba(255,255,255,0.12);

    backdrop-filter:blur(14px);

    border:1px solid rgba(255,255,255,0.15);

    border-radius:28px;

    padding:35px;

    box-shadow:
    0 10px 35px rgba(0,0,0,0.4);

    color:white;
}

.title{

    text-align:center;

    margin-bottom:28px;
}

.title h2{

    font-size:34px;

    font-weight:700;
}

.title i{

    color:#38bdf8;

    margin-right:10px;
}

.form-label{

    margin-bottom:8px;

    font-weight:600;

    color:#f8fafc;
}

.form-control{

    height:50px;

    border:none;

    border-radius:12px;

    background:rgba(255,255,255,0.9);

    padding-left:15px;

    font-size:15px;
}

.form-control:focus{

    box-shadow:
    0 0 0 3px rgba(56,189,248,0.3);

    border:none;
}

.update-btn{

    width:100%;

    height:52px;

    border:none;

    border-radius:14px;

    background:
    linear-gradient(
    135deg,
    #2563eb,
    #38bdf8
    );

    color:white;

    font-size:17px;

    font-weight:600;

    transition:0.3s;
}

.update-btn:hover{

    transform:translateY(-2px);

    box-shadow:
    0 8px 20px rgba(37,99,235,0.4);
}

.back-btn{

    width:100%;

    margin-top:15px;

    border-radius:14px;

    padding:12px;

    font-weight:600;
}

</style>

</head>

<body>

<div class="main-box">

    <div class="title">

        <h2>

            <i class="fa-solid fa-user-doctor"></i>

            Edit Doctor

        </h2>

    </div>

<form action="updateDoctor.jsp" method="post">

<input type="hidden"
name="id"
value="<%=id%>">

<div class="mb-3">

<label class="form-label">

Doctor Name

</label>

<input type="text"
name="doctor_name"
class="form-control"
value="<%=doctorName%>"
required>

</div>

<div class="mb-3">

<label class="form-label">

Specialization

</label>

<input type="text"
name="specialization"
class="form-control"
value="<%=specialization%>"
required>

</div>

<div class="mb-3">

<label class="form-label">

Phone Number

</label>

<input type="text"
name="phone"
class="form-control"
value="<%=phone%>"
required>

</div>

<div class="mb-3">

<label class="form-label">

Experience

</label>

<input type="text"
name="experience"
class="form-control"
value="<%=experience%>"
required>

</div>

<div class="mb-4">

<label class="form-label">

Available Time

</label>

<input type="text"
name="available_time"
class="form-control"
placeholder="10 AM - 2 PM"
value="<%=availableTime%>"
required>

</div>


</div>

<button type="submit"
class="update-btn">

<i class="fa-solid fa-pen-to-square"></i>

Update Doctor

</button>

<a href="viewDoctors.jsp"
class="btn btn-light back-btn">

<i class="fa-solid fa-arrow-left"></i>

Back to Doctors List

</a>

</form>

</div>

</body>
</html>