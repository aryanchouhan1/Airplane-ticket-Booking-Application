/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;

import Model.FlightModel;
import java.sql.*;
import java.util.ArrayList;

/**
 *
 * @author aryan
 */
public class FlightDao {
    public int inserFlightData(FlightModel fm)throws SQLException{
        String flightNo,flightName,fromCity,toCity,date,time,airportName,description;
        int travelDuration,ticketPrice;
        flightNo=fm.getFlightNo();
        flightName=fm.getFlightName();
        fromCity=fm.getFromCity();
        toCity=fm.getToCity();
        date=fm.getDate();
        time=fm.getTime();
        travelDuration=fm.getTravelDuration();
        airportName=fm.getAirportName();
        ticketPrice=fm.getTicketPrice();
        description=fm.getDescription();
        Connection con=MyConnection.getMyConnection();
        PreparedStatement ps=null;
        String sql="insert into flightData values(?,?,?,?,?,?,?,?,?,?)";
        ps = con.prepareStatement(sql);
        ps.setString(1, flightNo);
        ps.setString(2, flightName);
        ps.setString(3, fromCity);
        ps.setString(4, toCity);
        ps.setString(5, date);
        ps.setString(6, time);
        ps.setInt(7, travelDuration);
        ps.setString(8, airportName);
        ps.setInt(9, ticketPrice);
        ps.setString(10, description);
        
        if(ps.executeUpdate()==1)
            return 1;
        return 0;        
    }
    
    public ArrayList<FlightModel> searchAllData()throws SQLException{
        ArrayList<FlightModel> arr=new ArrayList<>();
        Connection con=MyConnection.getMyConnection();
        String sql="select * from flightData";
        PreparedStatement ps=con.prepareStatement(sql);
        ResultSet rs=ps.executeQuery();
        while(rs.next()){
            FlightModel fm=new FlightModel();
            fm.setFlightNo(rs.getString(1));
            fm.setFlightName(rs.getString(2));
            fm.setFromCity(rs.getString(3));
            fm.setToCity(rs.getString(4));
            fm.setDate(rs.getString(5));
            fm.setTime(rs.getString(6));
            fm.setTravelDuration(rs.getInt(7));
            fm.setAirportName(rs.getString(8));
            fm.setTicketPrice(rs.getInt(9));
            fm.setDescription(rs.getString(10));
            arr.add(fm);          
        }
        return arr;
    }
    
    public ArrayList<FlightModel> searchByFlightName(String fname)throws SQLException{
        ArrayList<FlightModel> arr=new ArrayList<>();
        Connection con=MyConnection.getMyConnection();
        String sql="select * from flightData where flightName=?";
        PreparedStatement ps=con.prepareStatement(sql);
        ps.setString(1, fname);
        ResultSet rs=ps.executeQuery();
        while(rs.next()){
            FlightModel fm=new FlightModel();
            fm.setFlightNo(rs.getString(1));
            fm.setFlightName(rs.getString(2));
            fm.setFromCity(rs.getString(3));
            fm.setToCity(rs.getString(4));
            fm.setDate(rs.getString(5));
            fm.setTime(rs.getString(6));
            fm.setTravelDuration(rs.getInt(7));
            fm.setAirportName(rs.getString(8));
            fm.setTicketPrice(rs.getInt(9));
            fm.setDescription(rs.getString(10));
            arr.add(fm);          
        }
        return arr;
    }
    
    public ArrayList<FlightModel> searchByFlightNo(String fno)throws SQLException{
        ArrayList<FlightModel> arr=new ArrayList<>();
        Connection con=MyConnection.getMyConnection();
        String sql="select * from flightData where flightNo=?";
        PreparedStatement ps=con.prepareStatement(sql);
        ps.setString(1, fno);
        ResultSet rs=ps.executeQuery();
        while(rs.next()){
            FlightModel fm=new FlightModel();
            fm.setFlightNo(rs.getString(1));
            fm.setFlightName(rs.getString(2));
            fm.setFromCity(rs.getString(3));
            fm.setToCity(rs.getString(4));
            fm.setDate(rs.getString(5));
            fm.setTime(rs.getString(6));
            fm.setTravelDuration(rs.getInt(7));
            fm.setAirportName(rs.getString(8));
            fm.setTicketPrice(rs.getInt(9));
            fm.setDescription(rs.getString(10));
            arr.add(fm);          
        }
        return arr;
    }
    
    
    public ArrayList<FlightModel> searchByFlightNoAndName(String fno,String fname)throws SQLException{
        ArrayList<FlightModel> arr=new ArrayList<>();
        Connection con=MyConnection.getMyConnection();
        String sql="select * from flightData where flightNo=? And flightName=?";
        PreparedStatement ps=con.prepareStatement(sql);
        ps.setString(1, fno);
        ps.setString(2, fname);
        ResultSet rs=ps.executeQuery();
        while(rs.next()){
            FlightModel fm=new FlightModel();
            fm.setFlightNo(rs.getString(1));
            fm.setFlightName(rs.getString(2));
            fm.setFromCity(rs.getString(3));
            fm.setToCity(rs.getString(4));
            fm.setDate(rs.getString(5));
            fm.setTime(rs.getString(6));
            fm.setTravelDuration(rs.getInt(7));
            fm.setAirportName(rs.getString(8));
            fm.setTicketPrice(rs.getInt(9));
            fm.setDescription(rs.getString(10));
            arr.add(fm);          
        }
        return arr;
    }
}
