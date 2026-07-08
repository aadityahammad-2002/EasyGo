<%-- 
    Document   : driver_update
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
        <title>Update Profile</title>
    </head>
    <body>
        <%
          

try{ 
        String email=null;

        String fname=request.getParameter("fname");
        String lname=request.getParameter("lname");
        String mob=request.getParameter("mob");
        String gen=request.getParameter("gen");
        String add=request.getParameter("add");
        String city=request.getParameter("city");
        String code=request.getParameter("code");
        String state=request.getParameter("state");
        String dob=request.getParameter("dob");  
        String vtype=request.getParameter("vtype");
        String vname=request.getParameter("vname");
        String vnumber=request.getParameter("vnumber");
        String dlicense=request.getParameter("dlicense");
        String rate=request.getParameter("rate");
        //out.print(fname+":"+lname+":"+mob+":"+gen+":"+city+":"+state+":"+dob+":"+vtype+":"+vname);
            HttpSession hs=request.getSession(false);
                 email=(String)hs.getAttribute("email");
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/EasyGo","root","sandeep");
             PreparedStatement ps = cn.prepareStatement("update driver_details set First_Name=?,Last_Name=?,Mobile=?,Gender=?,Address=?,City=?,Pincode=?,State=?,Date_of_Birth=?,Vehicle_Type=?,Vehicle_Name=?,Vehicle_Number=?,Driving_License=?,Price=? where Email=?");
            ps.setString(1, fname);
            ps.setString(2, lname);
            ps.setString(3, mob);
            ps.setString(4, gen);
            ps.setString(5, add);
            ps.setString(6, city);
            ps.setString(7, code);
            ps.setString(8, state);
            ps.setString(9, dob);
            ps.setString(10, vtype);
            ps.setString(11, vname);
            ps.setString(12, vnumber);
            ps.setString(13, dlicense);
            ps.setString(14, rate);
            ps.setString(15, email);
            boolean b = ps.execute();
         if(b==false){
        // out.print(fname+":"+vname+":"+vtype+":"+vnumber+":"+dlicense+":"+state+":"+dob);
              out.println("<script type=\"text/javascript\">");  
             out.println("confirm('Do you want to update Profile?');"); 
             out.println("</script>");
             RequestDispatcher rd1= request.getRequestDispatcher("driver_home.jsp");
             rd1.include(request, response);
         }
           
            
         
            cn.close();
        }
        catch(Exception e){
            out.println(e.getMessage());
        }
        
            %>
    </body>
</html>
