/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
/**
 *
 * @author mcs
 */
public class Verfied_Driver extends HttpServlet {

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
             RequestDispatcher rd3 = request.getRequestDispatcher("admin_navigation.jsp");
             rd3.include(request, response);
            Connection cn = MyConnection.getConnection();
            PreparedStatement ps = cn.prepareCall("select * from Driver_Details where Status =?");
            ps.setBoolean(1, true);
            ResultSet rs = ps.executeQuery();
            pw.print("<table border='2'>");
            pw.print("<caption><h2>List of Verified Drivers</h2></caption>");
            pw.println("<tr><th>ID</th><th>Frist Name</th><th>Last Name</th><th>Profile Photo</th><th>Email</th><th>Mobile</th><th>Gender</th><th>Address</th><th>City</th><th>Pincode</th><th>State</th><th>Date of Birth</th><th>Vehicle Type</th><th>Vehicle Name</th><th>Vehicle Number</th><th>Driving License</th><th>Fair Rate(Rs/km)</th><th>Vehicle Photo/th><th>Delete User</th></tr>");
            while(rs.next()){
                  String id = rs.getString(1);
            String fname = rs.getString(4);
            String lname = rs.getString(5);
            String email = rs.getString(2);
            String mob = rs.getString(6);
            String gen = rs.getString(7);
            String add = rs.getString(8);
            String city = rs.getString(9);
            String code = rs.getString(10);
            String state = rs.getString(12);
            String dob = rs.getString(13);
             String vtype = rs.getString(14);
            String vname = rs.getString(15);
            String vnumber = rs.getString(16);
            String dlicense = rs.getString(17);
            String rate= rs.getString(19);
            String vimage= rs.getString(20);
            String photo= rs.getString(21);
                        pw.print("<tr><td>"+id+"</td><td>"+fname+"</td><td>"+lname+"</td><td><img src=\"Driver_Photo//"+photo+"\" style=\"width:100px;height:100px\"></td><td>"+email+"</td><td>"+mob+"</td><td>"+gen+"</td><td>"+add+"</td><td>"+city+"</td><td>"+code+"</td><td>"+state+"</td><td>"+dob+"</td><td>"+vtype+"</td><td>"+vname+"</td><td>"+vnumber+"</td><td>"+dlicense+"</td><td>"+rate+"</td><td><img src=\"Vehicle_Photo//"+vimage+"\" style=\"width:100px;height:100px\"></td><td><a href='Rejection?email="+email+"'>Delete</a></td></th></tr>");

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
