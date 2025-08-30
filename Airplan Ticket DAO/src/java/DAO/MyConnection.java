package DAO;

import java.util.logging.Level;
import java.util.logging.Logger;
import java.sql.*;

public class MyConnection {
    static {
        try {
            Class.forName("com.mysql.jdbc.Driver");
        } catch (ClassNotFoundException ex) {
            Logger.getLogger(MyConnection.class.getName()).log(Level.SEVERE, null, ex);
        }
    }
    public static Connection getMyConnection()throws SQLException{
        Connection con=null;
        con=DriverManager.getConnection("jdbc:mysql://localhost:3306/flight","root","Aryan@1910");
        return con;
    }
}
