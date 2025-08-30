/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;

import Model.UserModel;
import java.sql.*;
/**
 *
 * @author aryan
 */
public class RegistrationDao {
    public int insertUser(UserModel u1) throws SQLException{
        String fName,lName,loginId,pass,cPass;
        fName=u1.getfName();
        lName=u1.getlName();
        loginId=u1.getLoginId();
        pass=u1.getPass();
        cPass=u1.getcPass();
        Connection con=null;
        PreparedStatement ps=null;
        con=MyConnection.getMyConnection();
        String sql="insert into registration values(?,?,?,?,?)";
        ps=con.prepareStatement(sql);
        ps.setString(1, fName);
        ps.setString(2, lName);
        ps.setString(3, loginId);
        ps.setString(4, pass);
        ps.setString(5, cPass);
        return ps.executeUpdate();
    }
    
    public int checkUser(String loginId,String pass) throws SQLException{
        Connection con=null;
        PreparedStatement ps=null;
        ResultSet rs=null;
        con=MyConnection.getMyConnection();
        String sql="select * from registration where loginId=? and pass=?";
        ps=con.prepareStatement(sql);
        ps.setString(1, loginId);
        ps.setString(2, pass);
        rs=ps.executeQuery();
        if(rs.next())
            return 1;
        return 0;
    }
}
