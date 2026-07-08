
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

public class Sign_In extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html");
        PrintWriter pw = resp.getWriter();
        RequestDispatcher rd = req.getRequestDispatcher("login.jsp");
        try {
            String username = req.getParameter("email");
            String password = req.getParameter("pswd");
            String user = req.getParameter("user");
            String email = null;
            String pass = null;
            String fname = null;
            String lname = null; 
            String mob="";
            String gen="";
            String city="";
            String add="";
            String state="";
            String dob="";
            String code="";
            String vtype="";
            String vname="";
            String vnumber="";
            String dlicense="";
            String rate="";
            String id="";
            String image="";
            String vimage="";
             Connection cn = MyConnection.getConnection();
           
            if (user.equals("Passenger")) {
                Statement smt = cn.createStatement();

                ResultSet rs = smt.executeQuery("select * from passenger_details where email = '" + username + "' ");

                while (rs.next()) {
                    email = rs.getString("Email");
                    pass = rs.getString("Password");
                    fname=rs.getString("First_Name");
                   lname=rs.getString("Last_Name");
                    mob=rs.getString("Mobile");
                    gen=rs.getString("Gender");
                    city=rs.getString("City");
                    state=rs.getString("State");
                    dob=rs.getString("Date_of_Birth");
                    id= rs.getString("id");
                    image= rs.getString("Photo");
                   }
                
                 if (username.equals(email)) {
                if (password.equals(pass)) {
                    HttpSession hs = req.getSession();
                    hs.setAttribute("email", username);
                    hs.setAttribute("fname", fname);
                    hs.setAttribute("lname", lname);
                    hs.setAttribute("mob", mob);
                    hs.setAttribute("gen", gen);
                    hs.setAttribute("city", city);
                    hs.setAttribute("state", state);
                    hs.setAttribute("dob", dob);
                    hs.setAttribute("id", id);
                    hs.setAttribute("image", image);
                    pw.println("<script type='text/javascript'>");
                    pw.println("alert('Login Successfully');");
                    pw.println("</script>");
                   // pw.print(id);
                    RequestDispatcher rd1 = req.getRequestDispatcher("passenger_home.jsp");
                    rd1.include(req, resp);
                } else {
                    pw.println("<script type=\"text/javascript\">");
                    pw.println("alert('Wrong Password!!');");
                    pw.println("</script>");
                    
                    rd.include(req, resp);
                }
            } else {

                pw.println("<script type=\"text/javascript\">");
                pw.println("alert('Email is Incorrect!!');");
                pw.println("</script>");
                rd.include(req, resp);
            }

            cn.close();
        } 
             else if (user.equals("Driver")) {
               Statement smt = cn.createStatement();

                ResultSet rs = smt.executeQuery("select * from driver_details where email = '" + username + "' ");

                while (rs.next()) {
                    id= rs.getString("id");
                    email = rs.getString("Email");
                    pass = rs.getString("Password");
                    fname=rs.getString("First_Name");
                   lname=rs.getString("Last_Name");
                    mob=rs.getString("Mobile");
                    gen=rs.getString("Gender");
                    add=rs.getString("Address");
                    city=rs.getString("City");
                    code=rs.getString("Pincode");
                    state=rs.getString("State");
                    dob=rs.getString("Date_of_Birth");
                    vtype=rs.getString("Vehicle_Type");
                    vname=rs.getString("Vehicle_Name");
                    vnumber=rs.getString("Vehicle_Number");
                    dlicense=rs.getString("Driving_License");
                    rate=rs.getString("Price");
                    image= rs.getString("Photo");
                    vimage= rs.getString("Vehicle_Image");
                    //pw.print(vimage);
                }
                 if (username.equals(email)) {
                if (password.equals(pass)) {
                    HttpSession hs = req.getSession();
                    hs.setAttribute("email", username);
                    hs.setAttribute("fname", fname);
                    hs.setAttribute("lname", lname);
                    hs.setAttribute("mob", mob);
                    hs.setAttribute("gen", gen);
                    hs.setAttribute("city", city);
                    hs.setAttribute("state", state);
                    hs.setAttribute("dob", dob);
                    hs.setAttribute("add", add);
                    hs.setAttribute("code", code);
                    hs.setAttribute("vtype", vtype);
                    hs.setAttribute("vname", vname);
                    hs.setAttribute("vnumber", vnumber);
                    hs.setAttribute("dlicense", dlicense);
                    hs.setAttribute("rate",rate);
                    hs.setAttribute("id", id);
                    hs.setAttribute("image", image);
                    hs.setAttribute("vimage", vimage);
                    pw.println("<script type=\"text/javascript\">");
                    pw.println("alert('Login Successfully');");
                    pw.println("</script>");
                    RequestDispatcher rd1 = req.getRequestDispatcher("driver_home.jsp");
                    rd1.include(req, resp);

                } else {
                    pw.println("<script type=\"text/javascript\">");
                    pw.println("alert('Wrong Password!!');");
                    pw.println("</script>");
                    
                    rd.include(req, resp);
                }
            } else {

                pw.println("<script type=\"text/javascript\">");
                pw.println("alert('Email or Password is Incorrect!!');");
                pw.println("</script>");
                rd.include(req, resp);
            }

            cn.close();

            } else if (user.equals("Admin")) {
                email="admin@gmail.com";
                pass = "Admin@123";
                
                 if (username.equals(email)) {
                if (password.equals(pass)) {
                    HttpSession hs = req.getSession();
                    hs.setAttribute("email", username);
                    pw.println("<script type=\"text/javascript\">");
                    pw.println("alert('Login Successfully');");
                    pw.println("</script>");
                    RequestDispatcher rd1 = req.getRequestDispatcher("admin_home.jsp");
                    rd1.include(req, resp);

                } else {
                    pw.println("<script type=\"text/javascript\">");
                    pw.println("alert('Wrong Password!!');");
                    pw.println("</script>");
                    
                    rd.include(req, resp);
                }
            } else {

                pw.println("<script type=\"text/javascript\">");
                pw.println("alert('Email or Password is Incorrect!!');");
                pw.println("</script>");
                rd.include(req, resp);
            }

            cn.close();
            } else {
                pw.println("<script type=\"text/javascript\">");
                pw.println("alert('Please Select User Type');");
                pw.println("</script>");
                rd.include(req, resp);
            }
        } 
            catch (Exception e) {
            //pw.println("<script type=\"text/javascript\">");
            //pw.println("alert('Login First!!');");
            pw.print(e.getMessage());
            //pw.println("</script>");
            //rd.include(req, resp);
        }
    }
}
           