
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.PreparedStatement;



public class Requested_Driver extends HttpServlet{

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html");
        PrintWriter pw = resp.getWriter();
        try{
             RequestDispatcher rd3 = req.getRequestDispatcher("admin_navigation.jsp");
             rd3.include(req, resp);
        Connection cn = MyConnection.getConnection();
                PreparedStatement  ps =cn.prepareCall("select * from Driver_Details where status=?");
                ps.setBoolean(1, false);
              ResultSet rs =ps.executeQuery();
               
             pw.println("<table border ='2'>");  
             pw.println("<caption><h2> Driver Verification</h2></caption>"); 
             pw.println("<tr><th>ID</th><th>Frist Name</th><th>Last Name</th><th>Email</th><th>Mobile</th><th>Gender</th><th>Address</th><th>City</th><th>Pincode</th><th>State</th><th>Date of Birth</th><th>Vehicle Type</th><th>Vehicle Name</th><th>Vehicle Number</th><th>Driving License</th><th>Fair Rate(Rs/km)</th><th>Approval</th><th>Rejection</th></tr>");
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
            String rate = rs.getString(19);
            
            pw.print("<tr><td>"+id+"</td><td>"+fname+"</td><td>"+lname+"</td><td>"+email+"</td><td>"+mob+"</td><td>"+gen+"</td><td>"+add+"</td><td>"+city+"</td><td>"+code+"</td><td>"+state+"</td><td>"+dob+"</td><td>"+vtype+"</td><td>"+vname+"</td><td>"+vnumber+"</td><td>"+dlicense+"</td><td>"+rate+"</td><td><a href='Approval?email="+email+"'>Approve</a></td><td><a href='Rejection?email="+email+"'>Reject</a></td</th></tr>");
                  }   
    
        cn.close();
        }
           catch(Exception e){
               pw.println("<script type=\"text/javascript\">");  
             pw.println("alert('Login First!!');"); 
             pw.println("</script>");
             RequestDispatcher rd = req.getRequestDispatcher("login.jsp");
             rd.include(req, resp);
        }
        }
    }
