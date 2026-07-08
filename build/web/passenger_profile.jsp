<%-- 
    Document   : passenger_profile
    Created on : Apr 30, 2024, 6:56:31 AM
    Author     : mcs
--%>

<%@page import="jakarta.servlet.RequestDispatcher" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>

<!DOCTYPE html>
<!--
Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Html.html to edit this template
-->
<html>
    <head>
        <title>Profile Page</title>
        <link rel="icon" type="image/x-icon" href="image//logo.jpeg">        
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <style>
            body{
                background-image: url("https://img.freepik.com/premium-photo/student-office-concept-back-school_41471-9383.jpg?w=740");
                background-repeat: repeat-y;
                background-size: 100%,100%;
            }
            * {
                box-sizing: border-box
            }

            .container {
                
                border: 2px solid #00640d;
                padding: 16px;
                margin-top: 200px;
               


            }
            .form1{

                display: inline-grid;
                align-content: center;
                margin: 100px 0px;
                width: 400px;
                height: 1200px;
                text-align: left;
            }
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

                .regibtn  {
                    background-color: #487e74;
                    color: white;
                    padding: 16px 20px;
                    margin: 8px 1px;
                    border: none;
                    cursor: pointer;
                    width: 48%;
                    opacity: 0.9;
                    font-size: large;
                    font-family: sans-serif;
                    text-decoration: none;
                }

                .registerbtn:hover, .deleterbtn:hover {
                    opacity:1;
                }
                #fname,#lname,#mob,#vehicle,#gen,#add,#state,#dob{
                    color: red;
                }
                .prfl img{
                    border: 2px solid black;
                    margin-left: 132px;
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
        
                
         
        <center>
      <form class ="form1" action="passenger_update.jsp" method="post">
                <div class="container">
                    <div class="prfl"> <h1><%=fname%>'s Profile</h1><img src="Passenger_Photo//<%=image%>" style="width:100px;height:100px"></div>
                   
                    <hr>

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
                    
                    <label><b>City</b></label><label id="add"><b> *</b></label><br>
                    <input type="text" placeholder="Enter City" name="city" value="<%=city%>"  id="add1" required><br/>
                    
                    <label><b>State</b></label><label id="state"><b> *</b></label><br>
                     <input type="text" name="state" id="state1" value="<%=state%>"  id="add1" requried><br/>
                        
                    <label><b>Date Of Birth</b></label><label id="dob"><b> *</b></label><br>
                    <input type="date" class="add"  name="dob" value="<%=dob%>"  id="dob1" required><br>
                    
                    
                    
                    <pre><input type="submit"  class="regibtn" value="Update"> <a  class="regibtn" id="deletebtn" href="Passenger_Delete?email="<%=email%>">  Delete Account  </a>
                    </pre>


                </div>
            </form>
        </center>      
                    <%
                     }
}
     catch(Exception e)
     {
         
          out.println("<script type=\"text/javascript\">");  
             out.println("alert('Please Login First');"); 
             out.println("</script>"); 
             response.sendRedirect("login.jsp");
     
     }
     %>
        </body>
    </html>
