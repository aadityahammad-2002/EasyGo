<%-- 
    Document   : driver_profile
    Created on : Apr 30, 2024, 6:56:31 AM
    Author     : mcs
--%>
<%@page import="jakarta.servlet.http.HttpServlet" %>
<%@page import="java.sql.Connection" %>
<%@page import="java.sql.Statement" %>
<%@page import="java.sql.DriverManager" %>
<%@page import="java.sql.ResultSet" %>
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
        <title>Billing</title>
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
                display: ruby-base-container;
                border: 2px solid #00640d;
                padding: 16px;
                margin-top: 100px;



            }
            .form1{
                margin-top:300px;
                float: left;
                align-content: center;
                width: 400px;
                height: 1200px;
                #email{
                    padding: 10px;
                    margin: 5px 0 22px 0;
                }

                input[type=text], input[type=password],input[type=email] ,input[type=number] {
                    width: 100%;
                    padding: 15px;
                    margin: 5px 0 22px 0;
                    display: inline-block;
                    border: none;
                    background: #f1f1f1;
                }

                input[type=text]:focus,input[type=password]:focus,input[type=email]:focus ,input[type=number]:focus {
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

                .regibtn {
                    background-color: #487e74;
                    color: white;
                    padding: 16px 20px;
                    margin: 8px 1px;
                    align-content: center;
                    cursor: pointer;
                    width: 100%;
                    opacity: 0.9;
                    font-size: large;
                    font-family: sans-serif;
                }
                #deletebtn{
                    text-decoration: none;
                }

                .regibtn:hover {
                    opacity:1;
                }
                #fname,#lname,#mob,#tenth,#twelth,#bg,#gen,#add,#state,#dob{
                    color: red;
                }
                #vehicle1{
                    text-transform: capitalize;
                }

            </style>
        </head>
        <body>

            <jsp:include page="driver_navigation.jsp" />
            <%   
               
        
        try
     {
       
                  String pickupAdd = "";
                String pickup = "";
                String dropAdd ="";
                String drop = "";
                String fname = "";
                String lname = "";
                String date ="";
                String id1 = "";
               
                String dist = "";
                String amount = "";
                String id = request.getParameter("id");
                       HttpSession hs=request.getSession(false);
                 String email=(String)hs.getAttribute("email");
                 String rate=(String)hs.getAttribute("rate");
                     Class.forName("com.mysql.cj.jdbc.Driver");
                     Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/EasyGo","root","sandeep");
            Statement smt = cn.createStatement();

                ResultSet rs = smt.executeQuery("select * from book where id = '" + id+ "' ");

                while (rs.next()) {
                    email = rs.getString("Driver_Email");
                       pickupAdd = rs.getString(8);
                 pickup = rs.getString(9);
                 dropAdd = rs.getString(12);
                 drop = rs.getString(13);
                 fname = rs.getString(4);
                 lname = rs.getString(5);
                 date = rs.getString(10);
                 id1 = rs.getString(1);
                 amount = rs.getString(5);
                 dist= rs.getString(10);
                 
                 
                   }
                
         String name=fname+" "+lname;
         String p=pickupAdd+" ,"+pickup;
         String d=dropAdd+" ,"+drop;
                 if(!email.equals(null))
        {%>
        
                
         
   
      <form class ="form1" action="update_amount.jsp">
                <div class="container">
                    <div class="prfl"> <h1>Ride Bill</h1>
                   
                    <hr>

                    <label><b>Booking ID</b></label><label id="fname"><b color="red"> *</b></label><br>
                    <input type="text" placeholder="Enter Email" name="id" value="<%=id1%>" id="fname1" readonly required><br>

                    <label><b>Passenger Name </b></label><label id="fname"><b color="red"> *</b></label><br>
                    <input type="text" placeholder="Enter First Name" name="fname" value="<%=name%>"  id="fname1" readonly required><br>

                    
                    <label><b>PickUp Location</b></label><label id="mob"><b> *</b></label><br>
                    <input type="text" placeholder="Enter Mobile" name="mob" id="mob1" value="<%=p%>" readonly required><br>
                   
                  
                    <label><b>Drop Location</b></label><label id="add"><b> *</b></label><br>
                    <input type="text" placeholder="Enter Address" name="add" value="<%=d%>" id="add1" readonly required><br/>
                    
                     <label><b>Fair Rate</b></label><label id="add"><b> *</b></label><br>
                    <input type="number" step="any" placeholder="Enter Rate(Rs/km)" value="<%=rate%>" name="rate" id="vehicle" readonly required><br>
                    
                    <label><b>Distance(in km)</b></label><label id="add"><b> *</b></label><br>
                    <input type="text" name="myInput" id="myInput" onkeyup="updateValue()">
                        
                    <label><b>Amount</b></label><label id="add"><b> *</b></label><br>
                    <input type="text" name="amount" id="amount" readonly >
   

    <script>
        function updateValue() {
            var inputValue = document.getElementById('myInput').value;
           
            var intValue=parseInt(inputValue);
            
        var result=intValue*<%=rate%>;
            document.getElementById('amount').value=result;
        }
    </script>

                    
                        
                   
                   
                    <pre><input type="submit" class="regibtn"value="Get Payment">   
                    </pre>


                </div>
            </form>
                    
                    <%
                     }
}
     catch(Exception e)
     {
             out.print(e.getMessage());
            // out.println("<script type=\"text/javascript\">");  
             //out.println("alert('Please Login First');"); 
             //out.println("</script>"); 
             //response.sendRedirect("login.jsp");
     
     }
     %>
        </body>
    </html>
