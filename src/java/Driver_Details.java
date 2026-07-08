
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;


public class Driver_Details extends HttpServlet{

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html");
        PrintWriter pw = resp.getWriter();
        RequestDispatcher rd2 = req.getRequestDispatcher("driver_navigation.jsp");
        //rd2.include(req, resp);
        try{
            String fname = req.getParameter("fname");
            String lname = req.getParameter("lname");
            String mob = req.getParameter("mob");
            String gen = req.getParameter("gen");
            String add = req.getParameter("add");
            String city = req.getParameter("city");
            String state = req.getParameter("state");
            String code = req.getParameter("code");
            String dob = req.getParameter("dob");
            String dlicense = req.getParameter("drivinglicense");
            String vname = req.getParameter("vehiclename");
            String vnumber = req.getParameter("vehiclenumber");
            String vtype = req.getParameter("vehicletype");
            String email = req.getParameter("email");
            String pass1 = req.getParameter("pswd");
            String pass2 = req.getParameter("cpswd");
             String rate = req.getParameter("rate");
             String e= email.toLowerCase();
             Connection cn = MyConnection.getConnection();
            RequestDispatcher rd = req.getRequestDispatcher("driver_details.jsp");

            if (e.contains("@") & e.endsWith(".com") & (e.contains("gmail") | e.contains("yahoo") | e.contains("outlook"))) {
               if (pass1.length() >= 8) {
                    if (pass1.equals(pass2)) {
                        if(mob.length()==10){
                            if(vnumber.length()==10){
                                if(dlicense.length()==15){
                       PreparedStatement ps = cn.prepareStatement("insert into Driver_Details(Email,Password,First_Name,Last_Name,Mobile,Gender,Address,City,State,Pincode,Date_of_Birth,Vehicle_Type,Vehicle_Name,Vehicle_Number,Driving_License,Price) values(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)");
            ps.setString(1, email);
            ps.setString(2, pass1);
            ps.setString(3, fname);
            ps.setString(4, lname);
            ps.setString(5, mob);
            ps.setString(6, gen);
            ps.setString(7, add);
            ps.setString(8, city);
            ps.setString(9, state);
            ps.setString(10, code);
            ps.setString(11, dob);
            ps.setString(12, vtype);
            ps.setString(13, vname);
            ps.setString(14, vnumber);
            ps.setString(15, dlicense);
            ps.setString(16, rate);
           

            boolean b = ps.execute();
            if(!b){
                
                 pw.println("<script type=\"text/javascript\">");  
             pw.println("alert('Your Request has been successfully Submitted!! Check Registered Email:"+email+" for Approval Status');"); 
             pw.println("</script>");
             RequestDispatcher rd3 = req.getRequestDispatcher("index.html");
             rd3.include(req, resp);
             cn.close();
            }
            }
           
            else{
                 pw.println("<script type=\"text/javascript\">");  
             pw.println("alert('Enter correct Driving License Number!!');"); 
             pw.println("</script>");
             rd.include(req, resp);
            }}
            else{
                 pw.println("<script type=\"text/javascript\">");  
             pw.println("alert('Enter correct Vehicle Number!!');"); 
             pw.println("</script>");
             rd.include(req, resp);
            }}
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