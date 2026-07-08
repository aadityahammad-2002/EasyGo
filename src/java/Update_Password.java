/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.PreparedStatement;
import java.sql.Connection;
import java.sql.ResultSet;

/**
 *
 * @author mcs
 */
public class Update_Password extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        RequestDispatcher rd = request.getRequestDispatcher("update_password.jsp");
        try {
            String dbemail="";
            String email=request.getParameter("email");
            String pass1=request.getParameter("pswd");
            String pass2=request.getParameter("cpswd");
             if (pass1.length() >= 8) {
                    if (pass1.equals(pass2)) {
                       
                Connection cn = MyConnection.getConnection();
                 PreparedStatement  ps1 =cn.prepareCall("select * from Driver_Details where Email=?");
             ps1.setString(1, email);
              ResultSet rs =ps1.executeQuery();
               
                  while(rs.next()){
          
            dbemail = rs.getString(2);
            
                  }
                  if(dbemail.equals(email)){
            PreparedStatement ps = cn.prepareCall("update Driver_Details set Password=? where Email=?");
            ps.setString(1, pass1);
            ps.setString(2, email);
             boolean b = ps.execute();
            if(!b){
                
                 out.println("<script type=\"text/javascript\">");  
             out.println("alert('Your Password has been Updated');"); 
             out.println("</script>");
                  }
                    }
                  else{
                      PreparedStatement ps = cn.prepareCall("update Passenger_Details set Password=? where Email=?");
            ps.setString(1, pass1);
            ps.setString(2, email);
             boolean b = ps.execute();
            if(!b){
                
                 out.println("<script type=\"text/javascript\">");  
             out.println("alert('Your Password has been Updated');"); 
             out.println("</script>");
                  }
                  }
           
             RequestDispatcher rd3 = request.getRequestDispatcher("index.html");
             rd3.include(request, response);
             cn.close();
            
            
                    }
            else {
                        out.println("<script type=\"text/javascript\">");
                        out.println("alert('Password does not match!!');");
                        out.println("</script>");
                        
                        rd.include(request, response);
             }}
         else {
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('Password must contain atleast 8 digit!!');");
                    out.println("</script>");
                    
                    rd.include(request, response);
                }

        }
        catch(Exception e){
            out.print(e.getMessage());
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
