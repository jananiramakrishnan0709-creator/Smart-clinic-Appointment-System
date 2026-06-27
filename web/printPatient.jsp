<%-- 
    Document   : printPatient
    Created on : 31 May 2026, 9:57:01 pm
    Author     : Ram
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
       <%@ page import="java.sql.*" %>

<%
int id = Integer.parseInt(request.getParameter("id"));

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/clinic",
    "root",
    "root"
);

PreparedStatement ps = con.prepareStatement(
    "SELECT * FROM patients WHERE id=?"
);

ps.setInt(1, id);

ResultSet rs = ps.executeQuery();

rs.next();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Patient Report</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body{
            background:#f4f6f9;
        }

        .report-box{
            width:600px;
            margin:50px auto;
            background:white;
            padding:30px;
            border-radius:12px;
            box-shadow:0px 4px 10px rgba(0,0,0,0.1);
        }

        @media print {
            .no-print{
                display:none;
            }
        }
    </style>
</head>

<body>

<div class="report-box">

    <h3 class="text-center mb-4">🏥 Patient Report</h3>

    <table class="table table-bordered">

        <tr>
            <th>ID</th>
            <td><%=rs.getInt("id")%></td>
        </tr>

        <tr>
            <th>Name</th>
            <td><%=rs.getString("name")%></td>
        </tr>

        <tr>
            <th>Age</th>
            <td><%=rs.getInt("age")%></td>
        </tr>

        <tr>
            <th>Gender</th>
            <td><%=rs.getString("gender")%></td>
        </tr>

        <tr>
            <th>Phone</th>
            <td><%=rs.getString("phone")%></td>
        </tr>

        <tr>
            <th>Disease</th>
            <td><%=rs.getString("disease")%></td>
        </tr>

        <tr>
            <th>Doctor</th>
            <td><%=rs.getString("doctor")%></td>
        </tr>

    </table>

    <div class="text-center no-print">

        <button class="btn btn-dark"
                onclick="window.print()">

            🖨 Print Report

        </button>

        <a href="viewpatient.jsp"
           class="btn btn-secondary">

            Back

        </a>

    </div>

</div>

</body>
</html>
    </body>
</html>
