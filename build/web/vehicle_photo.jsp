<%-- 
    Document   : passenger_photo
    Created on : May 11, 2024, 7:30:44 PM
    Author     : mcs
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<jsp:include page="driver_navigation.jsp" />
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        
        <title>Upload Vehicle Photo</title>
    </head>
     <style>
        body{
            font-size: 20px;
            overflow: auto;
            width: 100%;
            
            display: block;
           
        }
        .image_Upload{
            float: left;
            margin-left: 33%;
            width:33%;
            align-items: center;
            text-align: center;
            border : 3px solid #97d204;
            
        }
        .upldbtn {
    background-color: #afdb28;
  color: white;
  padding: 14px 20px;
  margin: 8px 0;
  border: none;
  cursor: pointer;
  width: 100%;
  font-size: 20px;
  font-weight: bolder;
}
input[type=file]{
  width: 100%;
  padding: 12px 20px;
  margin: 8px 0;
  display: inline-block;
  border: 1px solid #ccc;
  box-sizing: border-box;
  
}
    </style>
       <% try
     {
       
                HttpSession hs=request.getSession(false);
                String vimage=(String)hs.getAttribute("vimage");
                
                 %>


   
    <body>
         
         
        
        <br>
        <div class="image_Upload" align="center"><br>
    <br>
<h1  align="center">Upload Vehicle Photo</h1><hr>
<form action="Vehicle_Image" method="post" enctype="multipart/form-data">
   <label> Select Image :</label><br>
   <input type="file" name="image"><hr>
   <input type="submit" class="upldbtn" value="Upload Image">
</form>

</div><br>
    <center>
        <div> <br><img src="Vehicle_Photo//<%=vimage%>" style="width:1000px;height:1000px"></div>
                   
       </center>
    </body>
</html>
<%}
            catch(Exception e){
             //  out.println("<script type=\"text/javascript\">");  
             //out.println("alert('Something went wrong!!');"); 
             out.println("</script>");
             out.println(e.getMessage());
             RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
            // rd.include(request, response);
        }
           %>