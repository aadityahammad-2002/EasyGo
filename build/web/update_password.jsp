<%-- 
    Document   : update_password
    Created on : May 3, 2024, 1:51:51 PM
    Author     : mcs
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Password<!DOCTYPE html></title>
        
<style>
body { 
    
    background-image: url("https://cdn.wallpapersafari.com/68/66/PLgQbl.jpg");
                background-repeat: no-repeat;
                background-size: 100%,100%;
                font-family: Arial, Helvetica, sans-serif;
            
}
form {border: 3px solid #f1f1f1;
width: 400px;

margin-top: 156px;
margin-left: 450px;

}

input[type=email], input[type=password], .user{
  width: 100%;
  padding: 12px 20px;
  margin: 8px 0;
  display: inline-block;
  border: 1px solid #ccc;
  box-sizing: border-box;
}

button {
    background-color: #00ffcc;
  color: white;
  padding: 14px 20px;
  margin: 8px 0;
  border: none;
  cursor: pointer;
  width: 100%;
}

button:hover {
  opacity: 0.8;
}

.cancelbtn {
  width: auto;
  padding: 10px 18px;
  background-color: #f44336;
}

.imgcontainer {
  text-align: center;
  margin: 24px 0 12px 0;
  
}



.container {
  padding: 16px;

}


</style>
</head>
<body>
  <%
             
        String email=request.getParameter("mail");
        
       
            %>
<div class="imgcontainer">
   
  </div>
<form action="Update_Password" method="post">
  <h2 align="center">Reset your Password</h2>

  <div class="container">
      
    <label for="uname"><b>Username</b></label>
    <input type="email" placeholder="Enter Username" value="<%=email%>" readonly="" name="email" required>
       <label><b>Password </b></label><label id="fname"><b> *</b></label><br>
                    <input type="password" placeholder="Enter Password" name="pswd" id="fname1" required><br>
                    
                    <label><b>Confirm Password</b></label><label id="fname"><b > *</b></label><br>
                    <input type="password" placeholder="Renter Password" name="cpswd" id="fname1" required><br>
                    <hr>  
    <button  type="submit">Reset</button>
    
    

      
            
    </body>
</html>
