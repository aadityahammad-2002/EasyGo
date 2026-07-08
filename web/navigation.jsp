<%-- 
    Document   : navigation
    Created on : May 3, 2024, 3:21:04 PM
    Author     : mcs
--%>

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
        </style>
        </head>
    <body>
         
        <header >
            <div class="image1" ><img src="Images\\easygo.png" alt="logoof easygo"/></div>

            <nav class="navbar1">
                <ul>
                       <li class="dropdown">
                        <a href="javascript:void(0)" class="dropbtn">Contact Us <i class="arrow down"></i></a>
                        <div class="dropdown-content">
                            <hr>  <a href="mailto:easy.go.ride.09@gmail.com">easy.go.ride.09@gmail.com</a><hr>
                            <a href="driver_details.jsp">Call us on:+91 9783445069</a><hr>
                            
                        </div>
                    </li>
                   <li><a href="index.html">Home</a></li>
                    <li class="dropdown">
                        <a href="javascript:void(0)" class="dropbtn">Be Our Partner <i class="arrow down"></i></a>
                        <div class="dropdown-content">
                            <hr>  <a href="driver_details.jsp">Car</a><hr>
                            <a href="driver_details.jsp">Bike</a><hr>
                            <a href="driver_details.jsp">Auto</a><hr>
                        </div>
                    </li>
                  
                    <li><a href="passenger_details.jsp">Sign Up</a></li>
                    <li><a href="login.jsp">Login</a></li>
                   
                </ul>
                
            </nav>
        </header>
    </body>
</html>
