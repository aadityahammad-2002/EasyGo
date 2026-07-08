<%-- 
    Document   : passenger_details
    Created on : Apr 30, 2024, 6:56:31 AM
    Author     : mcs
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>

<!DOCTYPE html>
<!--
Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Html.html to edit this template
-->
<html>
    <head>
        <title>Booking</title>
        <link rel="icon" type="image/x-icon" href="image//logo.jpeg">        
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

       <style>
            body{
                background-image: url("Images//signup.png");
                background-repeat: repeat;
                background-size: 100%,100%;
            }
            * {
                box-sizing: border-box
            }

            .container {
                background-color: #afdb28 ;
                border: 2px solid #00640d;
                padding: 16px;
                margin-top: 200px;
               


            }
            .form1{
                
                display: inline-grid;
                align-content: center;
                margin: 150px 0px;
                width: 400px;
                height: 1200px;
                text-align: left;
                #email{
                    padding: 10px;
                    margin: 5px 0 22px 0;
                }

                input[type=text], input[type=password],input[type=email],input[type=date] ,input[type=number],input[type=time] {
                    width: 100%;
                    padding: 15px;
                    margin: 5px 0 22px 0;
                    display: inline-block;
                    border: none;
                    background: #f1f1f1;
                    
                }
               
                input[type=text]:focus ,input[type=password]:focus,input[type=email]:focus,input[type=date]:focus,input[type=number]:focus,input[type=time]:focus{
                    background-color: #ddd;
                    outline: none;
                    
                }

                .add{

                    width: 100%;
                    padding: 15px;
                    margin: 5px 0 22px 0;
                    display: inline-block;
                    border: none;
                    background: #f1f1f1;
                    font-family:  sans-serif;
                }

                .add:focus {
                    background-color: #ddd;
                    outline: none;
                    font-family:  sans-serif;
                }


                hr {
                    border: 1px solid #f1f1f1;
                    margin-bottom: 25px;
                }

                .registerbtn {
                    background-color: #487e74;
                    color: white;
                    padding: 16px 20px;
                    margin: 8px 1px;
                    border: none;
                    cursor: pointer;
                    width: 48%;
                    opacity: 0.9;
                    font-size: large;
                }

                .registerbtn:hover {
                    opacity:1;
                }
                #fname,#lname,#mob,#vehicle,#gen,#add,#state,#dob{
                    color: red;
                }
                .form2{
                    
                    border:2px solid black;
                }
            </style>
        </head>
        <body>

            <jsp:include page="passenger_navigation.jsp" />
            <%   
               
        
         String fname=null,lname=null,mob=null,gen=null,city=null,state=null,dob=null,email=null;
         try
     {
       
                HttpSession hs=request.getSession(false);
               String driverEmail=request.getParameter("email");
                 email=(String)hs.getAttribute("email");
                 fname = (String)hs.getAttribute("fname");
                 lname =(String)hs.getAttribute("lname");
                 mob=(String)hs.getAttribute("mob");
                 gen=(String)hs.getAttribute("gen");
                 city=(String)hs.getAttribute("city");
                 state=(String)hs.getAttribute("state");
                 dob=(String)hs.getAttribute("dob");
                 String image=(String)hs.getAttribute("image");
                 if(!email.equals(null))
        {%>
        
        <left>
            <form class ="form1" action="passenger_booking_request.jsp" method="post"  >
                <div class="container">
                    <h1>Booking Form</h1>
                    <p><b>Please fill in this form to book your Ride.</b></p>
                    <hr>

                    <label><b>Pick-Up Location  </b></label><br>
                    <hr>
                    <label><b>Address</b></label><label id="add"><b> *</b></label><br>
                    <input type="text" placeholder="Enter City" name="pickupcity" id="add1" required><br/>
                    <label><b>Pin Code</b></label><label id="add"><b> *</b></label><br>
                    <input type="number" placeholder="Enter Pin Code" name="pickup" id="fname1" required><br>
                    

                    <label><b>Drop Location </b></label><br>
                    <hr>
                    <label><b>Address</b></label><label id="add"><b> *</b></label><br>
                    <input type="text" placeholder="Enter City" name="dropcity" id="add1" required><br/>
                    <label><b>Pin Code</b></label><label id="add"><b> *</b></label><br>
                    <input type="number" placeholder="Enter Pin Code" name="drop" id="fname1" required><br>
                    
                    <label><b>Pick-Up Date</b></label><label id="dob"><b> *</b></label><br>
                    <input type="date" class="add"  name="date"   id="dob1" required><br>
                    <label><b>Pick-Up Time</b></label><label id="lname"><b> *</b></label><br>
                    <input type="time" placeholder="Enter Last Name" name="time" id="lname1" required><br/>
                    
                    <label><b> Captain Email  </b></label><br>
                    <input type="email" placeholder="Enter Email" name="driverEmail" value="<%=driverEmail%>" id="fname1" readonly required><br>
                     <label><b>Email  </b></label><label id="fname"><b color="red"> *</b></label><br>
                    <input type="email" placeholder="Enter Email" name="email" value="<%=email%>" id="fname1" readonly required><br>

                    <label><b>First Name </b></label><label id="fname"><b color="red"> *</b></label><br>
                    <input type="text" placeholder="Enter First Name" name="fname" value="<%=fname%>"  id="fname1" required><br>

                    <label><b>Last Name</b></label><label id="lname"><b> *</b></label><br>
                    <input type="text" placeholder="Enter Last Name" name="lname" id="lname1" value="<%=lname%>"  required><br/>

                    <label><b>Mobile No.</b></label><label id="mob"><b> *</b></label><br>
                    <input type="text" placeholder="Enter Mobile" name="mob" id="mob1" value="<%=mob%>"  required><br>
                   
                    <label><b>Gender</b></label><label id="gen"><b> *</b></label><br>
                    <% if(gen.equals("Male")){ %>
                    <input type="radio" checked="true" id="gen2" value='Male' name="gen"> <b>Male</b><br>  
                    <input type="radio"  id="gen2" value='Female' name="gen"> <b>Female</b><br><br>
                    <%} else{%>
                    <input type="radio"  id="gen2" value='Male' name="gen"> <b>Male</b><br> 
                    <input type="radio" checked="true" id="gen2" value='Female' name="gen"> <b>Female</b><br><br>
                    <%}%>
                    
                  
                    <hr>
                    <pre><input type="submit" class="registerbtn" value="Book Ride"> <button type="reset" class="registerbtn">Clear</button>
                    


                </div>
            </form>
            
        </left>
         <%
                     }
}
     catch(Exception e)
     {
         
         
             response.sendRedirect("near_by_vehicles.jsp");
     
     }
     %>
        </body>
    </html>

      