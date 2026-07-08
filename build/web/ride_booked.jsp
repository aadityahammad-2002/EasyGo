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
        <title>Booked Rides</title>
        <style>
            
            .table{
             border: 2px solid #00640d;
                padding: 16px;
                margin-top: 100px;
            float: left;            }
                
            
        </style>
    </head>
    <body>
          <jsp:include page="admin_navigation.jsp" />
         <%  
             try{
                 String pickupAdd = "";
                String pickup = "";
                String dropAdd ="";
                String drop = "";
                String fname = "";
                String lname = "";
                String date ="";
                String time = "";
                String id = "";
                String email = "";
                String rate = "";
                String diid = "";
                      
                     Class.forName("com.mysql.cj.jdbc.Driver");
                     Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/EasyGo","root","sandeep");
                      
             PreparedStatement  ps =cn.prepareCall("select * from book where Request=?");
           
            ps.setBoolean(1,true);
            ResultSet rs = ps.executeQuery();
         
            %>
    
        <center>
             <form class="table" method="post">
                  <table  border='2'>
                      <caption><h1><b>Booked Rides</b><h1></caption>
                       <tr><th>Id</th><th>First Name</th><th>Last Name</th><th>Pick Up Address</th><th>Drop Location</th><th>Date</th><th>Time</th><th>Price(Rs/k.m)</th><th>Driver Email</th><th>Driver Id</th></tr><%
             while(rs.next()){
                 pickupAdd = rs.getString(8);
                 pickup = rs.getString(9);
                 dropAdd = rs.getString(12);
                 drop = rs.getString(13);
                 fname = rs.getString(4);
                 lname = rs.getString(5);
                 date = rs.getString(10);
                 time = rs.getString(11);
                 id = rs.getString(1);
                 email = rs.getString(2);
                   String passEmail=rs.getString(3); 
                    PreparedStatement  ps1 =cn.prepareCall("select * from Driver_Details where email=?");
           
            ps1.setString(1,email);
            ResultSet rs1 = ps1.executeQuery();
              while(rs1.next()){
               rate = rs1.getString(19);
               diid = rs1.getString(1);
                           }
               out.print("<tr><td>"+id+"</td><td>"+fname+"</td><td>"+lname+"</td><td>"+pickupAdd+" ,"+pickup+"</td><td>"+dropAdd+" ,"+drop+"</td><td>"+date+"</td><td>"+time+"</td><td>"+rate+"</td><td>"+email+"</td><td>"+diid+"</td></tr>");
             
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