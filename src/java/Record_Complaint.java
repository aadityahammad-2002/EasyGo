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
import java.sql.PreparedStatement;
import java.sql.Connection;
import java.sql.ResultSet;
/**
 *
 * @author mcs
 */
public class Record_Complaint extends HttpServlet {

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
        try{
            
             String sub = request.getParameter("sub");
            String detail = request.getParameter("detail");
            HttpSession hs=request.getSession(false);
                String email=(String)hs.getAttribute("email");
                String fname=(String)hs.getAttribute("fname");
                String lname=(String)hs.getAttribute("lname");
                 String sub1 = "EasyGo:About Complaint";
            String msg="Hello "+fname+" "+lname+", This Message From EasyGo.Your complaint has been registered to us.";
           
           Connection cn = MyConnection.getConnection();
           //out.print(email+":"+fname+":"+lname+":"+sub+":"+detail);
            PreparedStatement ps = cn.prepareStatement("insert into Complaints(Email,First_Name,Last_Name,Subject,Detailed_Complaint) values(?,?,?,?,?)");
            ps.setString(1, email);
            ps.setString(2, fname);
            ps.setString(3, lname);
            ps.setString(4, sub);
            ps.setString(5, detail);
            
            boolean b = ps.execute();
            if(!b){
                 Mailer.send(email, sub1, msg);
                 out.println("<script type=\"text/javascript\">");  
             out.println("alert('Your Complaint has been successfully Registered!!');"); 
             out.println("</script>");
             RequestDispatcher rd = request.getRequestDispatcher("passenger_home.jsp");
             rd.include(request, response);
             cn.close();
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
