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
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
/**
 *
 * @author mcs
 */
public class Rejection extends HttpServlet {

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
        PrintWriter pw = response.getWriter();
        try  {
            String fname=null;
            String lname=null;
            String to=request.getParameter("email");
            Connection cn = MyConnection.getConnection();
             PreparedStatement  ps1 =cn.prepareCall("delete * from Driver_Details where Email=?");
             ps1.setString(1, to);
              ResultSet rs =ps1.executeQuery();
               
                  while(rs.next()){
          
            fname = rs.getString(4);
            lname = rs.getString(5);
                  }
            
            
            
            
            
            String sub = "EasyGo:Approval Request";
            String msg="Hello "+fname+" "+lname+", This Message From EasyGo.Sorry to inform you that your request has been rejected by us. You can Re-apply now with appropriate details and be our partner. ";
           
            PreparedStatement ps = cn.prepareCall("update Driver_Details set Status=? where Email=?");
            ps.setBoolean(1, true);
            ps.setString(2, to);
            boolean b = ps.execute();
            if(!b)
            {
                Mailer.send(to, sub, msg);
                pw.println("<script type=\"text/javascript\">");  
             pw.println("alert('Driver has been Rejected!!');"); 
             pw.println("</script>");
              RequestDispatcher rd1 = request.getRequestDispatcher("Requested_Driver");
                    rd1.include(request, response);
             
            }
        }
        catch(Exception e){
            pw.print(e.getMessage());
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
