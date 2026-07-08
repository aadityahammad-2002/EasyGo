<%-- 
    Document   : passenger_update
    Created on : May 2, 2024, 9:51:02 PM
    Author     : mcs
--%>
<%@page import="jakarta.servlet.RequestDispatcher" %>
<%@page import="jakarta.servlet.ServletException" %>
<%@page import="jakarta.servlet.http.HttpServlet" %>
<%@page import="jakarta.servlet.http.HttpServletRequest" %>
<%@page import="jakarta.servlet.http.HttpServletResponse" %>
<%@page import="java.io.IOException" %>
<%@page import="java.io.PrintWriter" %>
<%@page import="java.sql.Connection" %>
<%@page import="java.sql.DriverManager" %>
<%@page import="java.sql.PreparedStatement" %>
<%@page import="java.sql.ResultSet" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Ride Booking</title>
    </head>
    <body>
        <%
          

try{ 
        String driverEmail=request.getParameter("driverEmail");
        String email=request.getParameter("email");
        String fname=request.getParameter("fname");
        String lname=request.getParameter("lname");
        String mob=request.getParameter("mob");
        String gen=request.getParameter("gen");
        String pickupcity=request.getParameter("pickupcity");
        String pickup=request.getParameter("pickup");
        String date=request.getParameter("date");  
        String dropcity=request.getParameter("dropcity");
        String drop=request.getParameter("drop");
        String time=request.getParameter("time");
       // out.print(fname+":"+lname+":"+mob+":"+gen+":"+city+":"+state+":"+dob);
            
                
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/EasyGo","root","sandeep");
             PreparedStatement ps = cn.prepareStatement("insert into book (Driver_Email,Email,First_Name,Last_Name,Mobile,Gender,PickUp_Address,PickUp_Pincode,Date,Time,Drop_Address,Drop_Pincode) values(?,?,?,?,?,?,?,?,?,?,?,?)");
            ps.setString(1, driverEmail);
            ps.setString(2, email);
             ps.setString(3, fname);
            ps.setString(4, lname);
            ps.setString(5, mob);
            ps.setString(6, gen);
            ps.setString(7, pickupcity);
            ps.setString(8, pickup);
            ps.setString(9, date);
            ps.setString(10, time);
            ps.setString(11, dropcity);
            ps.setString(12, drop);
              
             boolean b = ps.execute();
         if(b==false){
     
         
            
            
             RequestDispatcher rd1= request.getRequestDispatcher("passenger_home.jsp");
             rd1.include(request,response);
             
            out.println("<script type=\"text/javascript\">");  
             out.println("alert('Request has been sent to Captain');"); 
             out.println("</script>");
             
         }
           
            
         
            cn.close();
        }
        catch(Exception e){
            out.println(e.getMessage());
        }
        
            %>
    </body>
</html>
