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
                background-image: url("Images//signup.png");
                background-repeat: repeat;
                background-size: 100%,100%;
          overflow: auto;
             font-family: sans-serif;
             font-size: 22px;
             
         }
         .updtlctn{
             float: left;
             margin-top: 150px;
             border: 2px solid black;
            width:30%;
            height: 200px;
            border-radius: 10px;
            
         }
         
         .updtlctn input[type=text]{
            width: 98%;
           
            background-color: transparent;
            padding: 11px 0px;     
            margin: 0px 2px;
            border: 2px solid black;
            appearance: none;
            font-size: 22px;
        }
        .updtlctn input[type=text]:focus{
             width: 98%;
           
            background-color: transparent;
            padding: 11px 0px;     
            margin: 0px 2px;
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
                    width:28%;
                    opacity: 0.9;
                    font-size: large;
                    font-family: sans-serif;
                    text-decoration: none;
                }

                .updtbtn:hover{
                    opacity:1;
                }
                #updta{
                    width: 50%;
                    color: red;
                    background-color: #487e74;
                    color: white;
                    padding: 16px 20px;
                    margin: 8px 1px;
                    border: none;
                    cursor: pointer;
                    margin-left: 5px;
                    opacity: 0.9;
                    font-size: large;
                    font-family: sans-serif;
                    text-decoration: none;
                    padding: 20px 50px;
                }
                .updtlctn b{
                    text-align: center;
                    margin-left: 40px;
                }
                 .popup {
      display: none;
      position: fixed;
      z-index: 1;
      left: 50%;
      top: 50%;
      transform: translate(-50%, -50%);
      background-color: #fefefe;
      padding: 20px;
      border: 1px solid #888;
    }

    .popup p {
      margin-bottom: 10px;
    }

    .popup button {
      background-color: #4CAF50;
      color: white;
      padding: 10px 15px;
      border: none;
      cursor: pointer;
    }
.popup button:hover {
      background-color: #97d204;
    }

    .close {
      float: right;
      font-size: 20px;
      font-weight: bold;
      cursor: pointer;
    }

            </style>
    <body>
   <jsp:include page="driver_navigation.jsp" />
      <jsp:include page="verification_form.jsp" />

        <%   
                
             
             
         try
     {
       
                HttpSession hs=request.getSession(false);
                String email=(String)hs.getAttribute("email");
                 if(!email.equals(null))
        {
              Class.forName("com.mysql.cj.jdbc.Driver");
             Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/EasyGo","root","sandeep");
             PreparedStatement ps = cn.prepareStatement("select * from book where Driver_Email=?");
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
             
            while(rs.next()){
               String req = rs.getString("Request");
               
                 String code = rs.getString("code");
                 String drop = rs.getString("Dropped");
                 String asuccess = rs.getString("amount_success");
                 //out.print(drop);
         
         int reque=Integer.parseInt(req);
         
         int dropped=Integer.parseInt(drop);
         int amt=Integer.parseInt(asuccess);
         
         
            if( reque==1 & dropped==1& amt==1){
            out.println("<script type=\"text/javascript\">");  
             out.println("alert('Payment Done');"); 
             out.println("</script>");
        }
   
            if( reque==0 & dropped==0){
                %>
               <div id="popup" class="popup">
  <span class="close" onclick="closePopup()">&times;</span>
  <p>You have new ride request!</p>
  <button onclick="viewContent()">View Request</button>
</div>
<%}
} %>
                <form action="Update_Driver_Location" method="post">
                    <div class="updtlctn">
                        
                        <label><b>Update Your Current Location</b></label>
                        
                     <input type="text" placeholder="Enter Pin Code" name="code" >
                     <input type="submit" class="updtbtn" value="Update">
                        
                      
                         <a  id="updtac" class="updtbtn" href="Take_Ride">  Take Ride  </a>
                          <a id="updtac" class="updtbtn" href="Stop_Taking_Ride">  Stop Ride  </a>
                    </div>
                        
                </form>
              
                <%
               
                    cn.close();
                    }
}               
              catch(Exception e)
     {
          out.println("<script type=\"text/javascript\">");  
             out.println("alert('Please Login First');"); 
             out.println("</script>");
            // out.print(e.getMessage());
            // e.printstacktrace();
            response.sendRedirect("login.jsp");
     }
     %>
            
        <h1></h1>
     
  <script>
  // Function to show the popup when the page loads
  window.onload = function() {
    document.getElementById('popup').style.display = 'block';
  };

  function closePopup() {
    document.getElementById('popup').style.display = 'none';
  }

  function viewContent() {
     document.getElementById('popup').style.display = 'none';
    window.location.href = 'ride_request.jsp'; 
  }
</script>

</script>
    </body>
</html>
