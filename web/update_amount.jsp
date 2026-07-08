<%-- 
    Document   : update_amount
    Created on : May 15, 2024, 11:38:49 PM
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
        <title>Billing</title>
    </head>
    <body>
       <%  
           try  {
           String id =request.getParameter("id");
                 String amount = request.getParameter("amount");
                 String dist = request.getParameter("myInput");
             HttpSession hs=request.getSession(false);
               //  out.print(id+"::"+dist+"::"+amount);
                String email=(String)hs.getAttribute("email");
           Class.forName("com.mysql.cj.jdbc.Driver");
                     Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/EasyGo","root","sandeep");
                      
             PreparedStatement  ps1 =cn.prepareCall("update Book set amount=?,distance_travelled=?  where  id=?");
             ps1.setString(1, amount);
             ps1.setString(2, dist);
             ps1.setString(3, id);
               boolean b1 = ps1.execute();
                 if(b1==false){
            //out.print(id+"::"+dist+"::"+amount);
           // String sub = "EasyGo: Ride Confimation";
           // String msg="Hello dear, This Message From EasyGo.Your ride has been successfully confirmed by our driver.Your OTP for ride is"+code+"."+fname+" "+lname+" will be reached to you shortly. Hope you will enjoy the ride. ";
           
               
                //Mailer.send(to, sub, msg);
                out.println("<script type=\"text/javascript\">");  
             out.println("alert('Ride has been Completed!!');"); 
             out.println("</script>");
              RequestDispatcher rd1 = request.getRequestDispatcher("driver_home.jsp");
                   rd1.forward(request, response);
             
            }}
            catch(Exception e){
             //  out.println("<script type=\"text/javascript\">");  
             //out.println("alert('Something went wrong!!');"); 
             out.println("</script>");
             out.println(e.getMessage());
             RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
            // rd.include(request, response);
        }
           %>
    </body>
</html>
