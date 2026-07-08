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
            .navbar1 li a,.dropbtn,.navbar1 li span{
                display: block;
                padding: 14px 16px;
                color:black;
                font-weight: bolder;
                text-decoration: none;
                font-size: 16px;
                
            }
            .navbar1 li a:hover ,li a:hover, .dropdown:hover .dropbtn,.dropdown-content a:hover,.navbar1 li span:hover{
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
                height:100%;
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
.dropdown-content hr form hr{
   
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
.sidenav {
  height: 100%;
  width: 0;
  position: fixed;
  z-index: 1;
  top: 0;
  right: 0;
  background-color: #111;
  overflow-x: hidden;
  transition: 0.5s;
  padding-top: 60px;
}

.sidenav a {
  padding: 8px 8px 8px 32px;
  text-decoration: none;
  font-size: 16px;
  color: #818181;
  display: block;
  transition: 0.3s;
}

.sidenav a:hover {
  color: #f1f1f1;
}

.sidenav .closebtn {
  position: absolute;
  top: 0;
  right: 25px;
  font-size: 36px;
  margin-left: 50px;
}

#main {
  transition: margin-left .5s;
  padding: 16px;
}

@media screen and (max-height: 450px) {
  .sidenav {padding-top: 15px;}
  .sidenav a {font-size: 16px;}
}
input[type=text]:focus,.detail:hover{
                    background-color: #ddd;
                    outline: none;
                    
                }
                input[type=text],.detail {
                    width: 100%;
                    padding: 10px;
                    margin: 5px 0 22px 0;
                    display: inline-block;
                    border: none;
                    background: #f1f1f1;
                    font-family: sans-serif;
                    font-size: 15px;
                    
                }
                .complnt{
                    font-family: sans-serif;
                    font: normal;
                    color: White;
                }
                .registerbtn {
                background-color: #487e74;
              color: white;
              padding: 8px 10px;
              margin: 4px 1px;
              border: none;
              cursor: pointer;
              width: 100%;
              opacity: 0.9;
              font-size: large;
            }

            .registerbtn:hover {
              opacity:1;
            }
            .pht{
                border-radius: 50%;
            }
            </style>
        </head>
    <body>
      
        <header>
            <div class="image1" ><img src="Images//easygo.png" alt="logoof easygo"/></div>

            <nav class="navbar1">
                <ul>
                     <%
                HttpSession hs=request.getSession(false);
                String name=(String)hs.getAttribute("fname");
                
                     %>  <li><a href="passenger_home.jsp"><img class="home" src="Images//home.png" alt="alt"/></a></li>
                    <li class="dropdown">
                        <a href="javascript:void(0)" class="dropbtn">Hi <%=name%> <i class="arrow down"></i></a>
                        <div class="dropdown-content">
                            <a href="passenger_profile.jsp">Edit Profile</a>
                            <a href="passenger_photo.jsp">Upload Photo</a>
                    
                            <a href="Passenger_Logout">Logout</a>
                        </div>
                    </li>
                    
                    <li><a href="past_rides.jsp">Previous Rides</a></li>
                    <li><span onclick="openNav()">Complaint</span></li>
                </ul>
                
            </nav>
        </header>
                 <div id="mySidenav" class="sidenav">
  <a href="javascript:void(0)" class="closebtn" onclick="closeNav()">&times;</a>
  <form action="Record_Complaint">
      <label class="complnt"><b>Complaint  </b></label></label><hr>
  <label class="complnt"><b>Subject  </b></label></label>
  <input type="text" placeholder="Enter Subject" name="sub"  required>
  <textarea class="detail" placeholder="Describe in Brief" name="detail" rows="18"  required></textarea>
   <input type="submit" class="registerbtn" value="Submit">                  
  </form>
</div>       
                        
                        <script>
function openNav() {
  document.getElementById("mySidenav").style.width = "250px";
  document.getElementById("main").style.marginLeft = "250px";
  document.body.style.backgroundColor = "rgba(0,0,0,0.4)";
}

function closeNav() {
  document.getElementById("mySidenav").style.width = "0";
  document.getElementById("main").style.marginLeft= "0";
  document.body.style.backgroundColor = "white";
}
</script>
    </body>
</html>
