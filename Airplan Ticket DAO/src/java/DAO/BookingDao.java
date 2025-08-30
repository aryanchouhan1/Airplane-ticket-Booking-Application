/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;

import Model.FlightBookingModel;
import java.util.ArrayList;
import java.sql.*;
/**
 *
 * @author aryan
 */
public class BookingDao {
    public int inserFlightData(FlightBookingModel fbm)throws SQLException{
        String flightName,userName,date,email,mobileNo;
        int noOfPerson,ticketPrice,finalTicketPrice;
        
        flightName=fbm.getFlightName();
        userName=fbm.getUserName();
        date=fbm.getDate();
        email=fbm.getEmail();
        mobileNo=fbm.getMobileNo();
        noOfPerson=fbm.getNoOfPerson();
        ticketPrice=fbm.getTicketPrice();
        finalTicketPrice=fbm.getFinalTicketPrice();
        Connection con=MyConnection.getMyConnection();
        PreparedStatement ps=null;
        String sql="insert into BookingData values(?,?,?,?,?,?,?,?)";
        ps = con.prepareStatement(sql);
        ps.setString(1, flightName);
        ps.setString(2, userName);
        ps.setString(3, mobileNo);
        ps.setString(4, date);
        ps.setString(5, email);
        ps.setInt(6, noOfPerson);
        ps.setInt(7, ticketPrice);
        ps.setInt(8, finalTicketPrice);      
        if(ps.executeUpdate()==1)
            return 1;
        return 0;        
    }
    
    public ArrayList<FlightBookingModel> searchAllData()throws SQLException{
        ArrayList<FlightBookingModel> arr=new ArrayList<>();
        Connection con=MyConnection.getMyConnection();
        String sql="select * from BookingData";
        PreparedStatement ps=con.prepareStatement(sql);
        ResultSet rs=ps.executeQuery();
        while(rs.next()){
            FlightBookingModel fbm=new FlightBookingModel();
            fbm.setFlightName(rs.getString(1));
            fbm.setUserName(rs.getString(2));
            fbm.setMobileNo(rs.getString(3));
            fbm.setDate(rs.getString(4));
            fbm.setEmail(rs.getString(5));
            fbm.setNoOfPerson(rs.getInt(6));
            fbm.setTicketPrice(rs.getInt(7));
            fbm.setFinalTicketPrice(rs.getInt(8));
            arr.add(fbm);          
        }
        return arr;
    }
    
    
    public ArrayList<FlightBookingModel> searchByFlightName(String fname)throws SQLException{
        ArrayList<FlightBookingModel> arr=new ArrayList<>();
        Connection con=MyConnection.getMyConnection();
        String sql="select * from BookingData where flightName=?";
        PreparedStatement ps=con.prepareStatement(sql);
        ps.setString(1, fname);
        ResultSet rs=ps.executeQuery();
        while(rs.next()){
            FlightBookingModel fbm=new FlightBookingModel();
            fbm.setFlightName(rs.getString(1));
            fbm.setUserName(rs.getString(2));
            fbm.setMobileNo(rs.getString(3));
            fbm.setDate(rs.getString(4));
            fbm.setEmail(rs.getString(5));
            fbm.setNoOfPerson(rs.getInt(6));
            fbm.setTicketPrice(rs.getInt(7));
            fbm.setFinalTicketPrice(rs.getInt(8));
            arr.add(fbm);          
        }
        return arr;
    }
    
    public ArrayList<FlightBookingModel> searchByEmail(String Email)throws SQLException{
        ArrayList<FlightBookingModel> arr=new ArrayList<>();
        Connection con=MyConnection.getMyConnection();
        String sql="select * from BookingData where Email=?";
        PreparedStatement ps=con.prepareStatement(sql);
        ps.setString(1, Email);
        ResultSet rs=ps.executeQuery();
        while(rs.next()){
            FlightBookingModel fbm=new FlightBookingModel();
            fbm.setFlightName(rs.getString(1));
            fbm.setUserName(rs.getString(2));
            fbm.setMobileNo(rs.getString(3));
            fbm.setDate(rs.getString(4));
            fbm.setEmail(rs.getString(5));
            fbm.setNoOfPerson(rs.getInt(6));
            fbm.setTicketPrice(rs.getInt(7));
            fbm.setFinalTicketPrice(rs.getInt(8));
            arr.add(fbm);                
        }
        return arr;
    }
    
    
    public ArrayList<FlightBookingModel> searchByFlightNameAndEmail(String Email,String fname)throws SQLException{
        ArrayList<FlightBookingModel> arr=new ArrayList<>();
        Connection con=MyConnection.getMyConnection();
        String sql="select * from BookingData where Email=? And flightName=?";
        PreparedStatement ps=con.prepareStatement(sql);
        ps.setString(1, Email);
        ps.setString(2, fname);
        ResultSet rs=ps.executeQuery();
        while(rs.next()){
            FlightBookingModel fbm=new FlightBookingModel();
            fbm.setFlightName(rs.getString(1));
            fbm.setUserName(rs.getString(2));
            fbm.setMobileNo(rs.getString(3));
            fbm.setDate(rs.getString(4));
            fbm.setEmail(rs.getString(5));
            fbm.setNoOfPerson(rs.getInt(6));
            fbm.setTicketPrice(rs.getInt(7));
            fbm.setFinalTicketPrice(rs.getInt(8));
            arr.add(fbm);          
        }
        return arr;
    }
}
