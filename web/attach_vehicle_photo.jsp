<%-- 
    Document   : attach_vehicle_photo
    Created on : May 10, 2024, 12:21:36 PM
    Author     : mcs
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Attach Vehicle Photo </title>
    </head>
    <body>
        <h1>Attach Vehicle Photo</h1>
        
        Select file: <br />
<form action="action_file_upload.jsp" method="post"
                        enctype="multipart/form-data">
<input type="file" name="file" />
<br />
<input type="submit" value="Upload File" />
</form>
        
        <a href="view_attached_photo.jsp">View</a>
   
    </body>
</html>
