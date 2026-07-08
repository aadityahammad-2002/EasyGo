<%-- 
    Document   : login
    Created on : May 3, 2024, 3:07:07 PM
    Author     : mcs
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Login</title>
<link rel="icon" type="image/x-icon" href="image//logo.jpeg">
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <jsp:include page="navigation.jsp" />
<style>
    
body {  background-image: url("Images//login.svg");
                background-repeat: no-repeat;
                background-size: 100%,100%;
                font-family: Arial, Helvetica, sans-serif;
                
}
form {border: 3px solid #f1f1f1;
width: 400px;
height: 550px;
position: initial;
margin-top: 100px;
display: inline-grid;
text-align: left;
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
    background-color: #afdb28;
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

.avatar {
    float: right;
  width: 20%;
  
}

.container {
  padding: 16px;

}

span.psw {
  float: right;
  padding-top: 16px;
}

@media screen and (max-width: 300px) {
  span.psw {
     display: block;
     float: none;
  }
  .cancelbtn {
     width: 100%;
  }
  
}
</style>
</head>
<body>
    
<center>
<form action="Sign_In" method="post">
  <h2 align="center">Login Form</h2>

  <div class="container">
       <label for="uname"><b>User Type</b></label><br/>
    <select class="user"  name="user"><option>Choose User</option><option value="Passenger">Passenger</option><option value="Driver">Driver</option>
    <option value="Admin">Admin</option></select><br/>
    <label for="uname"><b>Username</b></label>
    <input type="email" placeholder="Enter Username" name="email" required>

    <label for="psw"><b>Password</b></label>
    <input type="password" placeholder="Enter Password" name="pswd" required>
        
    <button  type="submit">Login</button>
    
    <label>
        Don't have a Account<a href="passenger_details.jsp">Sign Up</a>
    </label>
  </div>

  <div class="container" style="background-color:#f1f1f1">
    <button type="button" class="cancelbtn">Cancel</button>
    <span class="psw">Forgot <a href="forgot_password.jsp">password?</a></span>
  </div>
</form>
    </center>
</body>
</html>
