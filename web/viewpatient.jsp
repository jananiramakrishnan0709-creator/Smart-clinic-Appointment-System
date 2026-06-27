<%@ page import="java.sql.*" %>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>View Patients</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

   <style>

    body{

        margin:0;
        padding:0;

        font-family:'Segoe UI',sans-serif;

        background:
        linear-gradient(
        rgba(0,0,0,0.6),
        rgba(0,0,0,0.6)
        ),

        url('https://images.unsplash.com/photo-1586773860418-d37222d8fce3');

        background-size:cover;
        background-position:center;
        background-attachment:fixed;

    }

    .main-container{

        width:95%;

        margin:40px auto;

        background:rgba(255,255,255,0.95);

        border-radius:20px;

        padding:30px;

        box-shadow:
        0 8px 25px rgba(0,0,0,0.3);

    }

    /* Header */

    .header-section{

        display:flex;

        justify-content:space-between;

        align-items:center;

        margin-bottom:25px;

    }

    .title{

        font-size:34px;

        font-weight:bold;

        color:#1e293b;

    }

    .title i{

        color:#0ea5e9;

        margin-right:10px;

    }

    /* Add Button */

    .add-btn{

        background:#0ea5e9;

        color:white;

        padding:12px 20px;

        border-radius:10px;

        text-decoration:none;

        font-weight:600;

        transition:0.3s;

    }

    .add-btn:hover{

        background:#0284c7;

        transform:scale(1.05);

    }

    /* Search */

    .search-section{

        display:flex;

        gap:10px;

        margin-bottom:20px;

    }

    .search-input{

        border-radius:10px;

        padding:12px;

        border:1px solid #cbd5e1;

    }

    .search-input:focus{

        border-color:#0ea5e9;

        box-shadow:
        0 0 0 0.15rem rgba(14,165,233,0.2);

    }

    .search-btn{

        background:#10b981;

        color:white;

        border:none;

        padding:12px 18px;

        border-radius:10px;

        font-weight:600;

    }

    .search-btn:hover{

        background:#059669;

    }

    /* Table */

    .table{

        border-radius:15px;

        overflow:hidden;

        background:white;

    }

    .table thead{

        background:#0f172a;

        color:white;

    }

    .table th{

        padding:15px;

        border:none;

    }

    .table td{

        padding:14px;

        vertical-align:middle;

    }

    .table tbody tr:hover{

        background:#f1f5f9;

    }

    /* Disease Badge */

    .disease-badge{

        background:#fee2e2;

        color:#dc2626;

        padding:7px 12px;

        border-radius:20px;

        font-size:13px;

        font-weight:600;

    }

    /* Buttons */

    .action-btn{

        border:none;

        padding:8px 12px;

        border-radius:8px;

        color:white;

        transition:0.3s;

    }

    .edit-btn{
        background:#f59e0b;
    }

    .delete-btn{
        background:#ef4444;
    }

    .print-btn{
        background:#06b6d4;
    }

    .action-btn:hover{

        transform:translateY(-2px);

    }

    /* Dashboard */

    .dashboard-section{

        text-align:center;

        margin-top:30px;

    }

    .dashboard-btn{

        background:#2563eb;

        color:white;

        padding:12px 22px;

        border-radius:10px;

        text-decoration:none;

        font-weight:600;

        transition:0.3s;

    }

    .dashboard-btn:hover{

        background:#1d4ed8;
        

    }

</style>
</head>

<body>

<div class="container container-box">

    <h2 class="mb-4">Patient Records</h2>

    <!-- Search -->
    <form method="get" class="mb-3">
        <input type="text" name="search"
               placeholder="Search by name or disease"
               class="form-control w-25 d-inline">

        <button class="btn btn-primary">Search</button>
    </form>

    <!-- Add Button -->
    <a href="addpatient.jsp" class="btn btn-success mb-3">
        ➕ Add Patient
    </a>
    

    <table class="table table-bordered table-hover">

        <tr class="table-dark">
            <th>ID</th>
            <th>Name</th>
            <th>Age</th>
            <th>Gender</th>
            <th>Phone</th>
            <th>Disease</th>
            <th>Doctor</th>
            <th>Action</th>
            <th>Print</th>
        </tr>

<%
String search = request.getParameter("search");

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/clinic",
        "root",
        "root"
    );

    Statement st = con.createStatement();

    String query;

    if(search != null && !search.equals("")){
        query = "SELECT * FROM patients WHERE name LIKE '%"+search+"%' OR disease LIKE '%"+search+"%'";
    }
    else{
        query = "SELECT * FROM patients";
    }

    ResultSet rs = st.executeQuery(query);

    while(rs.next()){
%>

<tr>
    <td><%=rs.getInt("id")%></td>
    <td><%=rs.getString("name")%></td>
    <td><%=rs.getInt("age")%></td>
    <td><%=rs.getString("gender")%></td>
    <td><%=rs.getString("phone")%></td>
    <td><%=rs.getString("disease")%></td>
    <td><%=rs.getString("doctor")%></td>

    <td>
        <a href="editPatient.jsp?id=<%=rs.getInt("id")%>"
           class="btn btn-warning btn-sm">
           Edit
        </a>

        <a href="deletepatients.jsp?id=<%=rs.getInt("id")%>"
           class="btn btn-danger btn-sm"
           onclick="return confirm('Delete this patient?')">
           Delete
        </a>
    <td>
   <a href="printPatient.jsp?id=<%=rs.getInt("id")%>"
   class="btn btn-info btn-sm">🖨 Print

</a>
   

</td>
</tr>

<%
    }

    con.close();

}catch(Exception e){
    out.println(e);
}
%>

    </table>
<div class="text-center mt-4">
<a href="dashboard.jsp"
   class="btn btn-outline-primary px-4">

   🏠 Go to Dashboard

</a>
</div>
</div>

</body>
</html>