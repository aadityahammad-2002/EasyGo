<%-- 
    Document   : verify_passenger
    Created on : May 15, 2024, 9:02:04 PM
    Author     : mcs
--%>
<%@page import="jakarta.servlet.http.HttpServlet" %>
<%@page import="java.sql.Connection" %>
<%@page import="java.sql.PreparedStatement" %>
<%@page import="java.sql.DriverManager" %>
<%@page import="java.sql.ResultSet" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%--<jsp:include page="passenger_navigation.jsp" /> --%>
         <%  
             try{
                 
                String time = "";
                String id = "";
                String code = "";
               // String eCode=request.getParameter("eCode");
                String eCode=request.getParameter("ecode");
                       HttpSession hs=request.getSession(false);
                 String email=(String)hs.getAttribute("email");
                 String rate=(String)hs.getAttribute("rate");
                     Class.forName("com.mysql.cj.jdbc.Driver");
                     Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/EasyGo","root","sandeep");
             PreparedStatement  ps =cn.prepareCall("select * from book where Driver_Email=?");
           
            ps.setString(1,email);
            
            ResultSet rs = ps.executeQuery();
         while(rs.next()){
         code=rs.getString("code");
          id=rs.getString("id");
             }
        
           
             out.print(code);
             out.print(eCode);
               if (code.equals(eCode)) {
               PreparedStatement ps1 = cn.prepareCall("update book set dropped=? where id=?");
            ps1.setBoolean(1, true);
            ps1.setString(2, id);
             boolean b = ps1.execute();
           
         out.println("<script type=\"text/javascript\">");  
         out.println("alert('Passenger Verified');"); 
         out.println("</script>");
            
             RequestDispatcher rd = request.getRequestDispatcher("billing.jsp?id="+id);
             rd.forward(request, response);
             }
             else{
              out.println("<script type=\"text/javascript\">");  
             out.println("alert('Passenger not verified');"); 
             out.println("</script>");
             RequestDispatcher rd = request.getRequestDispatcher("driver_home.jsp");
            rd.include(request, response);
           }
             
             cn.close();
        }
           catch(Exception e){
             //  out.println("<script type=\"text/javascript\">");  
             //out.println("alert('Something went wrong!!');"); 
             out.println("</script>");
             out.println(e.getMessage());
             RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
            // rd.include(request, response);
        }
            %>
    </body>
</html>
