<%-- 
    Document   : passenger_home
    Created on : May 1, 2024, 10:20:16 PM
    Author     : mcs
--%>
<%@page import="jakarta.servlet.http.HttpServlet" %>
<%@page import="jakarta.servlet.http.HttpServlet" %>
<%@page import="java.sql.Connection" %>
<%@page import="java.sql.PreparedStatement" %>
<%@page import="java.sql.DriverManager" %>
<%@page import="java.sql.ResultSet" %>
<%@page import="jakarta.servlet.http.HttpServlet" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Home Page</title>
       
    </head>
     <style>
         body{
              
          
             font-family: sans-serif;
             font-size: 22px;
             
         }
        
         .updtlctn{
             float: left;
              display: inline-table;
            overflow: auto;
             margin-top: 200px;
             border: 2px solid black;
            width:30%;
            height: 200px;
            border-radius: 10px;
            margin-left: 172px;
         }
         
         .updtlctn input[type=text]{
            width: 70%;
           
            background-color: transparent;
            padding: 11px 0px;     
            margin: 0px 2px;
            border: 2px solid black;
            appearance: none;
            font-size: 22px;
        }
        .updtlctn input[type=text]:focus{
             width: 70%;
           
            background-color: transparent;
            padding: 11px 0px;     
            margin: 10px 2px;
            border: 2px solid black;
            border-radius: 0px;
            appearance: none;
            font-size: 22px;
        }
         .updtbtn  {
                    background-color: #487e74;
                    color: white;
                    padding: 16px 20px;
                    margin: 34px 1px;
                    border: none;
                    cursor: pointer;
                    width: 25%;
                    opacity: 0.9;
                    font-size: large;
                    font-family: sans-serif;
                    text-decoration: none;
                }

                .updtbtn:hover{
                    opacity:1;
                }
           
                .updtlctn b{
                    text-align: center;
                    margin-left: 40px;
                }
                
            </style>
    <body>
   
                <form action="verify_passenger.jsp" >
                    <div class="updtlctn">
                        
                        <label><b>Verify the Passenger</b></label>
                        
                     <input type="text" placeholder="Enter Verification Code" name="ecode" >
                     <input type="submit" class="updtbtn" value="Verify">
                        
                     
                    </div>
                        
                </form>
              
            
    
    </body>
</html>
