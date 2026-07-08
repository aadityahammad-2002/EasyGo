<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.io.*,java.util.*, javax.servlet.*" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page import="org.apache.commons.fileupload.*" %>
<%@ page import="org.apache.commons.fileupload.disk.*" %>
<%@ page import="org.apache.commons.fileupload.servlet.*" %>
<%@ page import="org.apache.commons.io.output.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Vehicle Photo Upload</title>
</head>
<body>
<%
   File file ;
   int maxFileSize = 5000 * 1024;
   int maxMemSize = 5000 * 1024;
   String filePath = "/D:/Java/Projects/EasyGo/web/Vehicle_Photo/";

   String contentType = request.getContentType();
   
   
   if ((contentType.indexOf("multipart/form-data") >= 0)) {

      DiskFileItemFactory factory = new DiskFileItemFactory();
      factory.setSizeThreshold(maxMemSize);
      factory.setRepository(new File("/var/tmp"));
      ServletFileUpload upload = new ServletFileUpload(factory);
      upload.setSizeMax( maxFileSize );
      try{ 
         List fileItems = upload.parseRequest(request);
         Iterator i = fileItems.iterator();
         out.println("<html>");
         out.println("<body>");
         while ( i.hasNext () ) 
         {
             FileItem fi = i.next();
            if ( !fi.isFormField() )  {
                String fieldName = fi.getFieldName();
                String fileName = "ankit.jpg";
                int li=fileName.lastIndexOf(".");
              String ext=fileName.substring(li+1, fileName.length());
               String driverid="101";
                String fn=driverid+"."+ext;
                boolean isInMemory = fi.isInMemory();
                long sizeInBytes = fi.getSize();
                file = new File( filePath + fn) ;
                fi.write( file ) ;
                out.println("Uploaded Filename: " + filePath + fn + "<br>");
           
   
    }
         }
         
      }catch(Exception ex) {
         out.println(ex);
      }
   }
   else{
     
      out.println("<p>No file uploaded</p>");
     
   }
%>
</body>
</html>