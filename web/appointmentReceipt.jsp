
<%@ page import="java.io.*" %>
<%@ page import="com.itextpdf.text.*" %>
<%@ page import="com.itextpdf.text.pdf.*" %>

<%

response.setContentType("application/pdf");

response.setHeader(
"Content-Disposition",
"attachment; filename=AppointmentReceipt.pdf"
);

Document document = new Document();

PdfWriter.getInstance(document, response.getOutputStream());

document.open();

Font titleFont =
new Font(Font.FontFamily.HELVETICA,24,Font.BOLD);

Font textFont =
new Font(Font.FontFamily.HELVETICA,14);

Paragraph title =
new Paragraph(
"Smart Clinic Appointment Receipt",
titleFont
);

title.setAlignment(Element.ALIGN_CENTER);

document.add(title);

document.add(new Paragraph(" "));

String patientName =
request.getParameter("patientName");

String doctorName =
request.getParameter("doctorName");

String appointmentDate =
request.getParameter("appointmentDate");

String appointmentTime =
request.getParameter("appointmentTime");

String reason =
request.getParameter("reason");

PdfPTable table = new PdfPTable(2);

table.setWidthPercentage(100);

table.setSpacingBefore(20f);

table.setSpacingAfter(20f);

table.addCell("Patient Name");
table.addCell(patientName);

table.addCell("Doctor Name");
table.addCell(doctorName);

table.addCell("Appointment Date");
table.addCell(appointmentDate);

table.addCell("Appointment Time");
table.addCell(appointmentTime);

table.addCell("Reason");
table.addCell(reason);

table.addCell("Status");
table.addCell("Confirmed");

document.add(table);

Paragraph thank =
new Paragraph(

"Thank You For Choosing Smart Clinic",

textFont

);

thank.setAlignment(Element.ALIGN_CENTER);

document.add(thank);

document.close();

%>
