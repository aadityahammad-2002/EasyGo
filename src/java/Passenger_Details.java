
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;


public class Passenger_Details extends HttpServlet{

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html");
        PrintWriter pw = resp.getWriter();
        RequestDispatcher rd2 = req.getRequestDispatcher("passenger_navigation.jsp");
        rd2.include(req, resp);
        try{
            String fname = req.getParameter("fname");
            String lname = req.getParameter("lname");
            String mob = req.getParameter("mob");
            String gen = req.getParameter("gen");
           
            String city = req.getParameter("city");
            String state = req.getParameter("state");
           
            String dob = req.getParameter("dob");
            
            String email = req.getParameter("email");
            String pass1 = req.getParameter("pswd");
            String pass2 = req.getParameter("cpswd");
             String e= email.toLowerCase();
             Connection cn = MyConnection.getConnection();
            RequestDispatcher rd = req.getRequestDispatcher("passenfer_details.jsp");

            if (e.contains("@") & e.endsWith(".com") & (e.contains("gmail") | e.contains("yahoo") | e.contains("outlook"))) {
               if (pass1.length() >= 8) {
                    if (pass1.equals(pass2)) {
                        if(mob.length()==10){
                            
                       PreparedStatement ps = cn.prepareStatement("insert into Passenger_Details(Email,Password,First_Name,Last_Name,Mobile,Gender,City,State,Date_of_Birth) values(?,?,?,?,?,?,?,?,?)");
            ps.setString(1, email);
            ps.setString(2, pass1);
            ps.setString(3, fname);
            ps.setString(4, lname);
            ps.setString(5, mob);
            ps.setString(6, gen);
          
            ps.setString(7, city);
            ps.setString(8, state);
          
            ps.setString(9, dob);
           
            
           

            boolean b = ps.execute();
            if(!b){
                
                 pw.println("<script type=\"text/javascript\">");  
             pw.println("alert('Account Created');"); 
             pw.println("</script>");
             resp.sendRedirect("login.jsp");
             cn.close();
            }
            }
            else{
                 pw.println("<script type=\"text/javascript\">");  
             pw.println("alert('Enter correct Mobile Number!!');"); 
             pw.println("</script>");
             rd.include(req, resp);
            }}
            else {
                        pw.println("<script type=\"text/javascript\">");
                        pw.println("alert('Password does not match!!');");
                        pw.println("</script>");
                        
                        rd.include(req, resp);
                    }
                } else {
                    pw.println("<script type=\"text/javascript\">");
                    pw.println("alert('Password must contain atleast 8 digit!!');");
                    pw.println("</script>");
                    
                    rd.include(req, resp);
                }}

            else {
                pw.println("<script type=\"text/javascript\">");
                pw.println("alert('Please Enter Proper Email!!');");
                pw.println("</script>");
                
                rd.include(req, resp);
            }

        }
        catch (Exception e) {

            pw.println(e.getMessage());

        }
    }
    
    
}