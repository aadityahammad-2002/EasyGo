<%-- 
    Document   : passenger_home
    Created on : May 1, 2024, 10:20:16 PM
    Author     : mcs
--%>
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
             font-family: sans-serif;
             font-size: 22px;
            
                background-image: url("Images//signup.png");
                background-repeat: repeat;
                background-size: 100%,100%;
            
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
            width: 70%;
           
            background-color: transparent;
            padding: 11px 0px;     
            margin: 0px 2px;
            border: 2px solid black;
            appearance: none;
            font-size: 22px;
        }
        .updtlctn input[type=text]:focus{
             width: 70%;
           
            background-color: transparent;
            padding: 11px 0px;     
            margin: 0px 2px;
            border: 2px solid black;
            border-radius: 0px;
            appearance: none;
            font-size: 22px;
        }
         .updtbtn  {
                    background-color: transparent;
                    color: white;
                    padding: 16px 20px;
                    margin: 34px 1px;
                    border: none;
                    cursor: pointer;
                    
                    opacity: 0.9;
                   width: 25%;
                }

                .updtbtn:hover{
                    opacity:1;
                    background-color: transparent;
                    outline: none;
                }
                
                .updtlctn b{
                    text-align: center;
                    margin-left: 40px;
                }
                .updtlctn img{
                    width: 50%;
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
        
    </style>
    <body>
        <jsp:include page="passenger_navigation.jsp" /> 
        <%   
            String bookId=null;
             String req=null;  
             String reject=null;
             String dropd=null;
             String amount_success=null;
         
         try
     {
       
                HttpSession hs=request.getSession(false);
                String name=(String)hs.getAttribute("fname");
                String email=(String)hs.getAttribute("email");
                String image=(String)hs.getAttribute("image");
                
                 if(!email.equals(null))
        {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/EasyGo","root","sandeep");
             PreparedStatement ps = cn.prepareStatement("select * from book where Email=?");
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
              
             while(rs.next()){
                 req = rs.getString("Request");
                 reject = rs.getString("Reject");
                 dropd = rs.getString("Dropped");
                 amount_success = rs.getString("amount_success");
       
        }
         PreparedStatement ps1 = cn.prepareStatement("select * from book where Email=? and  Request=? and Reject=? and dropped=?");
            ps1.setString(1, email);
            ps1.setBoolean(2, false);
             ps1.setBoolean(3, false);
              ps1.setBoolean(4, false);
              
            ResultSet rs1 = ps.executeQuery();
            while(rs1.next()){
                bookId = rs1.getString("id");
             HttpSession hs1 = request.getSession();
                   
                    hs1.setAttribute("bookId", bookId);
            }
        
         cn.close(); 
         int reque=Integer.parseInt(req);
         int rejque=Integer.parseInt(reject);
         int dropped=Integer.parseInt(dropd);
         int a_success=Integer.parseInt(amount_success);
         //out.print(a_success);
            if(reque==1 & dropped==0){
          out.println("<script type=\"text/javascript\">");  
             out.println("alert('Your Ride has been Confirmed.Captain will reached to you shortly');"); 
            out.println("</script>"); 
        }  if(rejque==1 & dropped==0){
       out.println("<script type=\"text/javascript\">");  
             out.println("alert('Your Ride has been Rejected by Captain due to some issues. Please try with new Captain');"); 
             out.println("</script>"); 
        }
           if(dropped==1&a_success==0){  
       out.println("<script type=\"text/javascript\">");  
             out.println("alert('Your Ride has been completed');"); 
              out.println("</script>"); 

          %>
           <div id="popup" class="popup">
  <span class="close" onclick="closePopup()">&times;</span>
  <p>Pay your Bill!</p>
  <button onclick="viewContent()">Pay</button>
</div>
<%
} 
        }
                      
                      
}
        
          catch(Exception e)
     {
          out.println("<script type=\"text/javascript\">");  
            // out.println("alert('Please Login First');"); 
             out.println("</script>");
             RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
            // rd.include(request, response);
             
     }
                  %>
       
<form action="near_by_vehicles.jsp" method="post">
                    <div class="updtlctn">
                        
                        <label><b>Search Near-By Vehicles</b></label>
                        
                     <input type="text" placeholder="Enter Pin Code" name="code" >
                     <button type="submit" class="updtbtn"><img src="Images//search.png" border='0' alt="search"></button> 
                        
                      
                        
                    </div>
                         </div>
                </form>
              
             <%  
                      
                      
                      
            
     %>
            
           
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
    window.location.href = 'passenger_payment.jsp'; 
  }
</script>

  
    </body>
</html>
