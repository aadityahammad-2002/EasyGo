<%-- 
    Document   : driver_details
    Created on : Apr 30, 2024, 11:50:18 AM
    Author     : mcs
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Registration</title>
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
                
                border: 2px solid #00640d;
                padding: 16px;
                margin-top: 500px;
               


            }
            .form1{

                display: inline-grid;
                align-content: center;
                margin: 100px 0px;
                width: 400px;
                height: 1200px;
                text-align: left;
                #email{
                    padding: 10px;
                    margin: 5px 0 22px 0;
                }

                input[type=text], input[type=password],input[type=email],input[type=date] ,input[type=number] {
                    width: 100%;
                    padding: 15px;
                    margin: 5px 0 22px 0;
                    display: inline-block;
                    border: none;
                    background: #f1f1f1;
                    
                }
               
                input[type=text]:focus ,input[type=password]:focus,input[type=email]:focus,input[type=date]:focus,input[type=number]:focus{
                    background-color: #ddd;
                    outline: none;
                    color:black;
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
                #fname,#lname,#mob,#gen,#add,#state,#dob{
                    color: red;
                }
                #vehicle1{
                    text-transform: uppercase;
                }

            </style>
        </head>
        <body>

             <jsp:include page="navigation.jsp" />
        <center>
            <form class ="form1" action="Driver_Details" method="post">
                <div class="container">
                    <h1>Driver Registration</h1>
                    <p><b>Please fill in this form to create an account.</b></p>
                    <hr>
                 
                    <label><b>First Name </b></label><label id="fname"><b color="red"> *</b></label><br>
                    <input type="text" placeholder="Enter First Name" name="fname" id="fname1" required><br>

                    <label><b>Last Name</b></label><label id="lname"><b> *</b></label><br>
                    <input type="text" placeholder="Enter Last Name" name="lname" id="lname1" required><br/>

                    <label><b>Mobile No.</b></label><label id="mob"><b> *</b></label><br>
                    <input type="text" placeholder="Enter Mobile Number" name="mob" id="mob1" required><br>
                    
                    <label><b>Email </b></label><label id="fname"><b color="red"> *</b></label><br>
                    <input type="email" placeholder="Enter Email" name="email" id="fname1" required><br>
                    
                    <label><b>Gender</b></label><label id="gen"><b> *</b></label><br>
                    <input type="radio" id="gen1" value='Male' name="gen"> <b>Male</b><br>   <input type="radio" id="gen2" value='Female' name="gen"> <b>Female</b><br><br>

                    <label><b>Address</b></label><label id="add"><b> *</b></label><br>
                    <input type="text" placeholder="Enter Address" name="add" id="add1" required><br/>
                    
                    <label><b>City</b></label><label id="add"><b> *</b></label><br>
                    <input type="text" placeholder="Enter City" name="city" id="add1" required><br/>

                    <label><b>State</b></label><label id="state"><b> *</b></label><br>
                   <input type="text" name="state" placeholder="Enter State" id="state1"  id="add1" requried><br/>
                        
                     <label><b>Pin Code</b></label><label id="add"><b> *</b></label><br>
                    <input type="number" placeholder="Enter Pincode" name="code" id="add1" required><br/>
                    
                    <label><b>Date Of Birth</b></label><label id="dob"><b> *</b></label><br>
                    <input type="date" class="add name="dob" id="dob1" required><br>
                    
                    <label><b>Vehicle Type</b></label><label id="gen"><b> *</b></label><br>
                    <input type="radio" id="vehicle" value='Car' name="vehicletype"> <b>Car</b><br> 
                    <input type="radio" id="vehicle" value='Auto' name="vehicletype"> <b>Auto</b><br>
                    <input type="radio" id="vehicle" value='Bike' name="vehicletype"> <b>Bike</b><br>
                    
                    <label><b>Vehicle Name</b></label><label id="vehicle"><b> *</b></label><br>
                    <input type="text" placeholder="Enter Vehicle Name" name="vehiclename" id="vehicle" required><br> 

                    <label><b>Vehicle Number</b></label><label id="vehicle"><b> *</b></label><br>
                    <input type="text" placeholder="Enter Vehicle Number" name="vehiclenumber" id="vehicle1" required><br>

                    <label><b>Driving License</b></label><label id="fname"><b> *</b></label><br>
                    <input type="text" placeholder="Enter Driving License" name="drivinglicense" id="vehicle1" required><br>
                    
                    <label><b>Fair Rate</b></label><label id="fname"><b> *</b></label><br>
                    <input type="number" placeholder="Enter Rate(Rs/km)" name=rate id="vehicle" required><br> 
                    
                    <label><b>Password </b></label><label id="fname"><b> *</b></label><br>
                    <input type="password" placeholder="Enter Password" name="pswd" id="fname1" required><br>
                    
                    <label><b>Confirm Password</b></label><label id="fname"><b> *</b></label><br>
                    <input type="password" placeholder="Renter Password" name="cpswd" id="fname1" required><br>
                    <hr>
                    <pre><input type="submit" class="registerbtn" value="Register"> <button type="reset" class="registerbtn">Clear</button>
                    </pre>


                </div>
            </form>
        </center>
        </body>
    </html>
