<%@ page import="java.sql.*" %>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>

<%
String doctorSelected = request.getParameter("doctor");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Book Appointment</title>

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

    width:650px;

    background:rgba(255,255,255,0.12);

    backdrop-filter:blur(15px);

    border:1px solid rgba(255,255,255,0.15);

    border-radius:28px;

    padding:40px;

    box-shadow:
    0 10px 35px rgba(0,0,0,0.4);

    color:white;
}

.title{

    text-align:center;

    margin-bottom:30px;
}

.title h2{

    font-size:38px;

    font-weight:700;
}

.title i{

    color:#38bdf8;

    margin-right:10px;
}

.title p{

    margin-top:8px;

    color:#e2e8f0;

    font-size:15px;
}

.form-label{

    margin-bottom:8px;

    font-weight:600;

    color:#f8fafc;
}

.form-control{

    height:52px;

    border:none;

    border-radius:14px;

    background:rgba(255,255,255,0.9);

    margin-bottom:18px;

    padding-left:15px;

    font-size:15px;
}

textarea.form-control{

    height:auto;
}

.form-control:focus{

    border:none;

    box-shadow:
    0 0 0 3px rgba(56,189,248,0.3);
}

.book-btn{

    width:100%;

    height:55px;

    border:none;

    border-radius:15px;

    background:
    linear-gradient(
    135deg,
    #2563eb,
    #38bdf8
    );

    color:white;

    font-size:18px;

    font-weight:600;

    transition:0.3s;
}

.book-btn:hover{

    transform:translateY(-2px);

    box-shadow:
    0 8px 20px rgba(37,99,235,0.4);
}

</style>

</head>

<body>

<div class="main-box">

    <div class="title">

        <h2>

            <i class="fa-solid fa-calendar-check"></i>

            Book Appointment

        </h2>

        <p>
            Smart Clinic Appointment System
        </p>

    </div>

<form action="bookAppointmentProcess.jsp" method="post">

<!-- Patient Name -->

<label class="form-label">

Patient Name

</label>

<input type="text"
name="patientName"
class="form-control"
placeholder="Enter Patient Name"
required>

<!-- Doctor -->

<label class="form-label">

Doctor Name

</label>

<select name="doctorName"
class="form-control"
onchange="loadDoctor(this.value)"
required>

<option value="">

Select Doctor

</option>

<%

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/clinic",
"root",
"root"
);

Statement st = con.createStatement();

ResultSet rs = st.executeQuery(
"SELECT * FROM doctors"
);

while(rs.next()){

%>

<option value="<%=rs.getString("doctor_name")%>"
<%= (doctorSelected != null &&
doctorSelected.equals(rs.getString("doctor_name")))
? "selected" : "" %>>

<%=rs.getString("doctor_name")%>
-
<%=rs.getString("specialization")%>

</option>

<%
}

con.close();

}catch(Exception e){

out.println(e);

}

%>

</select>

<!-- Appointment Date -->

<label class="form-label">

Appointment Date

</label>

<input type="date"
name="appointmentDate"
class="form-control"
min="<%= java.time.LocalDate.now() %>"
required>

<script>

document.querySelector(
'input[name="appointmentDate"]'
).addEventListener('change', function(){

    var selectedDate = new Date(this.value);

    var day = selectedDate.getDay();

    // Sunday = 0

    if(day == 0){

        alert("Sunday Clinic Closed!");

        this.value = "";

    }

});

</script>

<!-- Time Slot -->

<label class="form-label">

Appointment Time

</label>

<select name="appointmentTime"
class="form-control"
required>

<option value="">

Select Time Slot

</option>

<%

if(doctorSelected != null){

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con2 = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/clinic",
"root",
"root"
);

PreparedStatement ps =
con2.prepareStatement(

"SELECT available_time FROM doctors WHERE doctor_name=?"

);

ps.setString(1, doctorSelected);

ResultSet rs2 = ps.executeQuery();

if(rs2.next()){

String timeRange =
rs2.getString("available_time");

if(timeRange != null &&
timeRange.contains("-")){

String[] parts =
timeRange.split("-");

java.time.LocalTime start =
java.time.LocalTime.parse(parts[0].trim());

java.time.LocalTime end =
java.time.LocalTime.parse(parts[1].trim());

while(start.isBefore(end)){

String slotStart =
start.toString();

start =
start.plusMinutes(15);

String slotEnd =
start.toString();

%>

<option value="<%=slotStart%>-<%=slotEnd%>">

<%=slotStart%>
-
<%=slotEnd%>

</option>

<%
}
}
}

con2.close();

}catch(Exception e){

out.println(e);

}

}
%>

</select>

<!-- Reason -->

<label class="form-label">

Reason

</label>

<textarea name="reason"
class="form-control"
rows="3"
placeholder="Enter Reason"></textarea>

<!-- Button -->

<button type="submit"
class="book-btn">

<i class="fa-solid fa-check"></i>

Confirm Appointment

</button>

</form>

</div>

<script>

function loadDoctor(val){

window.location.href =
"bookAppointment.jsp?doctor=" + val;

}

</script>

</body>
</html>