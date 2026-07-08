<%-- 
    Document   : near_by_vehicles
    Created on : May 3, 2024, 4:48:01 PM
    Author     : mcs
--%>
<%@page import="jakarta.servlet.http.HttpServlet" %>
<%@page import="java.sql.Connection" %>
<%@page import="java.sql.PreparedStatement" %>
<%@page import="java.sql.DriverManager" %>
<%@page import="java.sql.ResultSet" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Available Vehicles</title>
        <style>
            
            .table{
             border: 2px solid #00640d;
                padding: 16px;
                margin-top: 100px;
            float: left;            }
                
            
        </style>
    </head>
    <body>
        <jsp:include page="passenger_navigation.jsp" />
         <%  
             try{
                      String code=request.getParameter("code");
                     Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/EasyGo","root","sandeep");
            PreparedStatement ps = cn.prepareStatement("select id,First_Name,Email,Last_Name,Vehicle_Type,Vehicle_Name,Price from driver_details where  Pincode=? ");
           // ps.setBoolean(1, true);
            ps.setString(1,code);
            ResultSet rs = ps.executeQuery();
            
            %>
    
        <center>
            <form class="table" method="post">
                  <table  border='2'>
           <caption><h1><b>Available Vehicles</b><h1></caption>
            <tr><th>Id</th><th>Vehicle</th><th>Vehicle Number</th><th>First Name</th><th>Last Name</th><th>Price(Rs/k.m)</th><th>Book</th></tr><%
            while(rs.next()){
                String vtype = rs.getString("Vehicle_Type");
                String vname = rs.getString("Vehicle_Name");
                String fname = rs.getString("First_Name");
                String lname = rs.getString("Last_Name");
                String rate = rs.getString("Price");
                String email = rs.getString("Email");
                String id = rs.getString("id");
                out.print("<tr ><td>"+id+"</td><td>"+vtype+"</td><td>"+vname+"</td><td>"+fname+"</td><td>"+lname+"</td><td>"+rate+"</td><td><a href='booking.jsp?email="+email+"'>Book</a></td></tr>");
            }
            %></table>
            </form>
    </center>
      <%
            
            cn.close(); 
                      
                      
                      
}
              catch(Exception e)
     {
          out.println(e.getMessage());  
             
     }
%>
    </body>
</html>
