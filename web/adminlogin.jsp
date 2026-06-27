
<%@ page contentType="text/html;charset=UTF-8" %>

<html>
<head>
<title>Admin Login - Smart Clinic</title>

<!-- Font Awesome -->
<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"/>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{

    height:100vh;

    display:flex;

    justify-content:center;

    align-items:center;

    background:
    linear-gradient(
    rgba(0,0,0,0.45),
    rgba(0,0,0,0.45)
    ),

    url('https://images.unsplash.com/photo-1586773860418-d37222d8fce3');

    background-size:cover;
    background-position:center;

}

/* LOGIN CARD */

.card{

    width:420px;

    padding:45px;

    border-radius:28px;

    background:rgba(255,255,255,0.12);

    backdrop-filter:blur(14px);

    border:1px solid rgba(255,255,255,0.2);

    box-shadow:
    0 8px 32px rgba(0,0,0,0.3);

}

/* TITLE */

.title{

    text-align:center;

    margin-bottom:35px;

}

.title h1{

    color:white;

    font-size:36px;

    font-weight:700;

    letter-spacing:1px;

}

.title i{

    color:#00d4ff;

    margin-right:10px;

}

/* LABEL */

label{

    display:block;

    color:white;

    margin-bottom:10px;

    font-size:16px;

    font-weight:500;

}

/* INPUT */

.input-box{

    width:100%;

    height:55px;

    padding:0 20px;

    border:none;

    outline:none;

    border-radius:15px;

    background:rgba(255,255,255,0.18);

    color:white;

    font-size:16px;

    margin-bottom:25px;

    border:1px solid rgba(255,255,255,0.15);

}

.input-box::placeholder{

    color:#e0e0e0;

}

/* BUTTON */

.btn{

    width:100%;

    height:58px;

    border:none;

    border-radius:15px;

    background:
    linear-gradient(to right,#00c6ff,#0072ff);

    color:white;

    font-size:20px;

    font-weight:600;

    cursor:pointer;

    transition:0.3s;

    box-shadow:
    0 5px 15px rgba(0,114,255,0.4);

}

.btn:hover{

    transform:translateY(-3px);

    box-shadow:
    0 8px 20px rgba(0,114,255,0.6);

}

/* ERROR MESSAGE */

.error{

    margin-top:20px;

    background:rgba(255,0,0,0.15);

    border:1px solid rgba(255,0,0,0.3);

    color:white;

    padding:12px;

    border-radius:12px;

    text-align:center;

    font-weight:500;

}

/* FOOTER */

.footer{

    margin-top:25px;

    text-align:center;

    color:#f1f1f1;

    font-size:14px;

}

</style>
</head>

<body>

<div class="card">

    <div class="title">

        <h1>

            <i class="fa-solid fa-hospital"></i>

            Smart Clinic

        </h1>

    </div>

    <form method="post">

        <label>

            <i class="fa-solid fa-user"></i>

            Username

        </label>

        <input
            type="text"
            name="username"
            class="input-box"
            placeholder="Enter admin username"
            required
        >

        <label>

            <i class="fa-solid fa-lock"></i>

            Password

        </label>

        <input
            type="password"
            name="password"
            class="input-box"
            placeholder="Enter password"
            required
        >

        <button type="submit" class="btn">

            <i class="fa-solid fa-right-to-bracket"></i>

            Login

        </button>

    </form>

<%
if(request.getMethod().equalsIgnoreCase("POST")) {

    String username = request.getParameter("username");
    String password = request.getParameter("password");

    if(username.equals("admin") && password.equals("12345")) {

        session.setAttribute("admin", username);

        response.sendRedirect("dashboard.jsp");

    } else {
%>

    <div class="error">

        ❌ Invalid Username or Password

    </div>

<%
    }
}
%>

    <div class="footer">

        © 2026 Smart Clinic Management System

    </div>

</div>

</body>
</html>
