import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.Statement;


public class Driver_Delete extends HttpServlet{

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html");
        PrintWriter pw = resp.getWriter();
        String roll=req.getParameter("roll");
         try{
            
             HttpSession hs=req.getSession(false);
                String email=(String)hs.getAttribute("email");
            Connection cn = MyConnection.getConnection();
            Statement s = cn.createStatement();
            int i=s.executeUpdate("delete from driver_details where Email='"+email+"'");
           
            if(i>0){
                 pw.println("<script type=\"text/javascript\">");  
             pw.println("confirm('Do you want to Delete Account?');"); 
             pw.println("</script>");
              RequestDispatcher rd = req.getRequestDispatcher("index.html");
             rd.include(req, resp);
              pw.println("<script type=\"text/javascript\">");  
             pw.println("alert('Your Account has bee successfully Deleted!!');"); 
             pw.println("</script>");
            }
         
            cn.close();
        }
        catch(Exception e){
            pw.println(e.getMessage());
        }
   

    
    
    }
}