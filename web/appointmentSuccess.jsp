
<!DOCTYPE html>
<html>
<head>

<title>Appointment Booked</title>

<meta charset="UTF-8">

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
}

.success-box{

    width:500px;

    background:rgba(255,255,255,0.12);

    backdrop-filter:blur(14px);

    border:1px solid rgba(255,255,255,0.15);

    border-radius:28px;

    padding:45px;

    text-align:center;

    box-shadow:
    0 10px 35px rgba(0,0,0,0.4);

    color:white;
}

.success-icon{

    font-size:90px;

    color:#22c55e;

    margin-bottom:25px;

    animation:pop 0.5s ease;
}

@keyframes pop{

    0%{
        transform:scale(0);
    }

    100%{
        transform:scale(1);
    }
}

h2{

    font-size:34px;

    font-weight:700;

    margin-bottom:12px;

    color:#22c55e;
}

p{

    color:#e2e8f0;

    margin-bottom:28px;

    font-size:15px;
}

.btn-custom{

    padding:13px 24px;

    border:none;

    border-radius:14px;

    font-weight:600;

    text-decoration:none;

    transition:0.3s;

    margin:8px;

    display:inline-block;
}

.dashboard-btn{

    background:
    linear-gradient(
    135deg,
    #2563eb,
    #38bdf8
    );

    color:white;
}

.dashboard-btn:hover{

    transform:translateY(-2px);

    color:white;

    box-shadow:
    0 8px 20px rgba(37,99,235,0.4);
}

.pdf-btn{

    background:
    linear-gradient(
    135deg,
    #ef4444,
    #dc2626
    );

    color:white;
}

.pdf-btn:hover{

    transform:translateY(-2px);

    color:white;

    box-shadow:
    0 8px 20px rgba(239,68,68,0.4);
}

</style>

</head>

<body>

<div class="success-box">

<i class="fa-solid fa-circle-check success-icon"></i>

<h2>

Appointment Booked Successfully

</h2>

<p>

Your appointment has been confirmed successfully.

</p>

<!-- PDF BUTTON -->

<a href="appointmentReceipt.jsp?
patientName=<%=request.getParameter("patientName")%>
&doctorName=<%=request.getParameter("doctorName")%>
&appointmentDate=<%=request.getParameter("appointmentDate")%>
&appointmentTime=<%=request.getParameter("appointmentTime")%>
&reason=<%=request.getParameter("reason")%>"

class="btn-custom pdf-btn">

<i class="fa-solid fa-file-pdf"></i>

Download Receipt PDF

</a>

<!-- DASHBOARD BUTTON -->

<a href="viewAppointments.jsp"
class="btn-custom dashboard-btn">

<i class="fa-solid fa-house"></i>

View Appointments

</a>

</div>

</body>
</html>
