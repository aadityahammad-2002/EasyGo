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
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 *
 * @author mcs
 */
public class Check_Complaints extends HttpServlet {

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
            RequestDispatcher rd3 = request.getRequestDispatcher("admin_navigation.jsp");
             rd3.include(request, response);
            Connection cn = MyConnection.getConnection();
           PreparedStatement  ps =cn.prepareCall("select * from Complaints where Resolve=?");
                ps.setBoolean(1, false);
            ResultSet rs = ps.executeQuery();
            out.print("<table border='2'align='left'>");
            out.print("<caption><h1><b>Passenger's Complaints</b><h1></caption>");
            out.print("<tr><th>First Name</th><th>Last Name</th><th>Email</th><th>Subject</th><th>Detailed Complaint</th><th>Status</th></tr>");
            while(rs.next()){
                 String id = rs.getString(1);
                 String email = rs.getString(2);
                String fname = rs.getString(3);
                String lname = rs.getString(4);
                String sub = rs.getString(5);
                String detail = rs.getString(6);
                out.print("<tr ><td>"+fname+"</td><td>"+lname+"</td><td>"+email+"</td><td>"+sub+"</td><td>"+detail+"</td><td><a href='Resolved_Complaints?id="+id+"'>Resolve</a></td</tr>");
            }
            out.print("</table>");
            cn.close();
        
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
