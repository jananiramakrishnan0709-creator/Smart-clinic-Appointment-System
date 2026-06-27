<%-- 
    Document   : update
    Created on : 29 May 2026, 1:15:03 pm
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

PreparedStatement ps =
con.prepareStatement("SELECT * FROM appointments WHERE id=?");

ps.setInt(1,id);

ResultSet rs = ps.executeQuery();

rs.next();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Update Status</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

</head>

<body>

<div class="container mt-5">

    <div class="card p-4">

        <h3>Update Appointment Status</h3>

        <form action="updateProcess.jsp" method="post">

            <input type="hidden" name="id" value="<%=rs.getInt("id")%>">

            <label>Status</label>

            <select name="status" class="form-control mb-3">

                <option>Pending</option>
                <option>Confirmed</option>
                <option>Completed</option>
                <option>Cancelled</option>

            </select>

            <button class="btn btn-success">
                Update
            </button>

        </form>

    </div>

</div>

</body>
</html>
    </body>
</html>
