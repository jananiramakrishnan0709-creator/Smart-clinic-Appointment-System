<%@ page import="java.sql.*" %>

<%

int id =
Integer.parseInt(
request.getParameter("id")
);

String doctorName =
request.getParameter("doctor_name");

String specialization =
request.getParameter("specialization");

String phone =
request.getParameter("phone");

String experience =
request.getParameter("experience");

String availableTime =
request.getParameter("available_time");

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
"UPDATE doctors SET doctor_name=?, specialization=?, phone=?, experience=?, available_time=? WHERE id=?"

);

ps.setString(1,doctorName);
ps.setString(2,specialization);
ps.setString(3,phone);
ps.setString(4,experience);
ps.setString(5,availableTime);
ps.setInt(6,id);

ps.executeUpdate();

con.close();

response.sendRedirect("viewDoctors.jsp");

}catch(Exception e){

out.println(e);

}
%>