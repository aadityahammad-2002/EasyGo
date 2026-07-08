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
import jakarta.servlet.http.HttpSession;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
/**
 *
 * @author mcs
 */
public class Ride_Reject extends HttpServlet {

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
           
             HttpSession hs=request.getSession(false);
                String to=request.getParameter("email");
                String email=(String)hs.getAttribute("email");
                
           
            Connection cn = MyConnection.getConnection();
             PreparedStatement  ps1 =cn.prepareCall("update Book set request=?,reject = ?  where Driver_Email=? and dropped=?");
             ps1.setBoolean(1, false);
             ps1.setBoolean(2, true);
             ps1.setString(3, email);
              ps1.setBoolean(4, false);
               boolean b1 = ps1.execute();
                 if(b1==false){
            
            String sub = "EasyGo: Ride Denined";
            String msg="Hello dear, This message From EasyGo.We Apologies,Your ride has been declined by our driver.Try again to enjoy the ride our driver will be there for you. Hope you will cooperate with us. ";
           
               
                Mailer.send(to, sub, msg);
                pw.println("<script type=\"text/javascript\">");  
             pw.println("alert('Ride has been declined!!');"); 
             pw.println("</script>");
              RequestDispatcher rd1 = request.getRequestDispatcher("driver_home.jsp");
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
