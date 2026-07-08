
import jakarta.servlet.RequestDispatcher;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import java.io.PrintWriter;

@MultipartConfig
@WebServlet("/AddImage")
public class Driver_Image extends HttpServlet {

    private static final long serialVersionUID = 1L;

    public Driver_Image() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // TODO Auto-generated method stub
        response.getWriter().append("Served at: ").append(request.getContextPath());
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter pw = response.getWriter();
       // pw.println("In do post method of Add Image servlet.");
        HttpSession hs = request.getSession(false);
        String email = (String) hs.getAttribute("email");
        String id = (String) hs.getAttribute("id");
        Part file = request.getPart("image");
        //pw.print(email+":"+id);
        String imageFileName = file.getSubmittedFileName();
        // get selected image file name
        int index = imageFileName.lastIndexOf(".");
        String ext = imageFileName.substring(index + 1, imageFileName.length());

        String fn = email + id + "." + ext;
        //pw.println("Selected Image File Name : " + fn);

        String uploadPath = "D:/Java/Projects/EasyGo/web/Driver_Photo/" + fn;  // upload path where we have to upload our actual image
       // pw.println("Upload Path : " + uploadPath);

        // Uploading our selected image into the images folder
        try {

            FileOutputStream fos = new FileOutputStream(uploadPath);
            InputStream is = file.getInputStream();

            byte[] data = new byte[is.available()];
            is.read(data);
            fos.write(data);
            fos.close();

        } catch (Exception e) {
            pw.println(e.getMessage());
        }
        //**********************

        //getting database connection (jdbc code)
        Connection connection = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/EasyGo", "root", "sandeep");
            PreparedStatement stmt;
            String query = "update Driver_details set photo=? where id=?";
            stmt = connection.prepareStatement(query);
            stmt.setString(1, fn);
            stmt.setString(2, id);
            int row = stmt.executeUpdate(); // it returns no of rows affected.

            if (row > 0) {
                pw.println("<script type=\"text/javascript\">");
                pw.println("alert('Image uploaded successfully.');");
                pw.println("</script>");
            } else {
                pw.println("<script type=\"text/javascript\">");
                pw.println("alert('Failed to upload image.');");
                pw.println("</script>");
            }

        } catch (Exception e) {
            RequestDispatcher rd1 = request.getRequestDispatcher("login.jsp");
                    rd1.include(request, response);}

    }

}
