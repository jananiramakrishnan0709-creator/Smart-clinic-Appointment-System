<%-- 
    Document   : downloadReport.jsp
    Created on : 29 May 2026, 1:38:15 pm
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
<%@ page import="com.itextpdf.text.*" %>
<%@ page import="com.itextpdf.text.pdf.*" %>

<%
response.setContentType("application/pdf");
response.setHeader("Content-Disposition","attachment; filename=appointments.pdf");

Document document = new Document();

PdfWriter.getInstance(document, response.getOutputStream());

document.open();

Font titleFont = new Font(Font.FontFamily.HELVETICA, 18, Font.BOLD);

document.add(new Paragraph("Hospital Appointment Report", titleFont));
document.add(new Paragraph(" "));

PdfPTable table = new PdfPTable(5);

table.addCell("Patient");
table.addCell("Doctor");
table.addCell("Date");
table.addCell("Time");
table.addCell("Status");

try {

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/clinic",
        "root",
        "root"
    );

    Statement st = con.createStatement();

    ResultSet rs = st.executeQuery("SELECT * FROM appointments");

    while(rs.next()){

        table.addCell(rs.getString("patient_name"));
        table.addCell(rs.getString("doctor_name"));
        table.addCell(rs.getString("appointment_date"));
        table.addCell(rs.getString("appointment_time"));
        table.addCell(rs.getString("status"));

    }

    con.close();

} catch(Exception e) {
    document.add(new Paragraph("Error: " + e.getMessage()));
}

document.add(table);

document.close();
%>
    </body>
</html>
