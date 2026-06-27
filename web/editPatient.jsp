<%-- 
    Document   : editPatient
    Created on : 25 May 2026, 3:50:26 pm
    Author     : Ram
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        
<%
int id = Integer.parseInt(request.getParameter("id"));

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/clinic",
    "root",
    "root"
);

PreparedStatement ps =
con.prepareStatement("SELECT * FROM patients WHERE id=?");

ps.setInt(1,id);

ResultSet rs = ps.executeQuery();

rs.next();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Patient</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

<div class="card p-4">

<h2>Edit Patient</h2>

<form action="updatepatients.jsp" method="post">

<input type="hidden" name="id"
value="<%=rs.getInt("id")%>">

<input type="text" name="name"
value="<%=rs.getString("name")%>"
class="form-control mb-3">

<input type="number" name="age"
value="<%=rs.getInt("age")%>"
class="form-control mb-3">

<input type="text" name="gender"
value="<%=rs.getString("gender")%>"
class="form-control mb-3">

<input type="text" name="phone"
value="<%=rs.getString("phone")%>"
class="form-control mb-3">

<input type="text" name="disease"
value="<%=rs.getString("disease")%>"
class="form-control mb-3">

<input type="text" name="doctor"
value="<%=rs.getString("doctor")%>"
class="form-control mb-3">

<button class="btn btn-primary">
Update Patient
</button>

</form>

</div>
</div>

</body>
</html>
    </body>
</html>
