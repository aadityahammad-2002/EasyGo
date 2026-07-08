/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */


import java.sql.Connection;
import java.sql.DriverManager;
public class MyConnection {
    public static Connection getConnection (){
        Connection cn = null;
        try
        {
            Class.forName("com.mysql.cj.jdbc.Driver");
            cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/EasyGo","root","sandeep");
            
            
            
        }
        catch(Exception e)
        {
            System.out.println(e.getMessage());
        }
    
    return cn;
    
    } 
}
