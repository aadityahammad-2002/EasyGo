<%-- 
    Document   : passenger_navigation
    Created on : May 2, 2024, 7:29:03 PM
    Author     : mcs
--%>
<%@page import="jakarta.servlet.http.HttpServlet" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<!--
Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Html.html to edit this template
-->
<html>
    <head>
        
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
             <style>
                header{
                position: fixed;
                background-color: white;
                width: 100%;
                height:90px;
                margin:-10px;
               font-family: Arial, Helvetica, sans-serif;
                
                
            }
            .navbar1{

                display: inline;
                float: right;

            }
            .navbar1 ul{
                overflow: auto;

            }
            .navbar1 li{
                float: left;
                list-style: none;
                padding: 4px 5px;
                margin: 8px 10px;
            }
            .navbar1 li a,.dropbtn{
                display: block;
                padding: 14px 16px;
                color:black;
                font-weight: bolder;
                text-decoration: none;
                font-size: 16px;
                
            }
            .navbar1 li a:hover ,li a:hover, .dropdown:hover .dropbtn,.dropdown-content a:hover{
                background-color: #97d204;
                border-radius: 15px;
                text-align: center;
                
            }

            .navbar1 input{
                border-radius: 40px;
                padding:3px 10px;
            }
            .image1 img{
                display:inline;
                float: left;
                width:15%;
                height:20%;
                margin: 8px 10px;
            }
        
           

 



.dropdown-content {
  display: none;
  background-color: #f9f9f9;
  min-width: 50px;
  box-shadow: 0px 8px 16px 0px rgba(0,0,0,0.2);
  z-index: 1;
}

.dropdown-content a {
  color: black; 
  text-decoration: none;
  display: inline-block;
  text-align: center;
}
.dropdown-content hr{
   
    height: 3px;
   background-color: #97d204;
}

.dropdown:hover .dropdown-content {
  display: block;
  text-align: left;
}
  
.arrow {
  border: solid black;
  border-width: 0 3px 3px 0;
  display: inline-block;
  padding: 3px;
}
.down {
  transform: rotate(45deg);
  -webkit-transform: rotate(45deg);
}

.home{
    width:22px;
    height: 25px;
    padding: 0px;
    margin-top: -5px;
}
            </style>
        </head>
    <body>
      
        <header>
            <div class="image1" ><img src="data:image/png;base64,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" alt="logoof easygo"/></div>

            <nav class="navbar1">
                <ul>
                     <%
                HttpSession hs=request.getSession(false);
                String name=(String)hs.getAttribute("fname");
                     %>  <li><a href="driver_home.jsp"><img class="home" src="Images//home.png" alt="alt"/></a></li>
                    <li class="dropdown">
                        <a href="javascript:void(0)" class="dropbtn">Hi <%out.print(name);%> <i class="arrow down"></i></a>
                        <div class="dropdown-content">
                            <a href="driver_profile.jsp">Edit Profile</a>
                            <a href="vehicle_photo.jsp">Vehicle Photo</a>
                            <a href="driver_photo.jsp">Upload Photo</a>
                            <a href="Driver_Logout">Logout</a>
                        </div>
                    </li>
                    
                    <li><a href="#">Help</a></li>
                    <li><a href="#" >Contact Us</a></li>
                </ul>
                
            </nav>
        </header>
    </body>
</html>
