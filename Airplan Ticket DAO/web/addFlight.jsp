<%@page import="DAO.FlightDao"%>
<%@page import="Model.FlightModel"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add Flight Page</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #f0f8ff; /* Light blue background */
                color: #000080; /* Dark blue text */
            }
            table {
                width: 30%;
                margin: 10px auto;
                border-collapse: collapse;
            }
            th, td {
                padding: 9px;
                border: 1px solid #000080; /* Dark blue borders */
            }
            th {
                background-color: #add8e6; /* Light blue background for headers */
                color: #000080; /* Dark blue text for headers */
                text-align: left;
            }
            td {
                background-color: #e6f7ff; /* Even lighter blue background for table data */
            }
            #mainHeading{
                background-color: blue;
            }
            input[type="text"] {
                width: 92%;
                padding: 8px;
                border: 1px solid #000080; /* Dark blue border for input fields */
                border-radius: 4px;
            }
            input[type="submit"], input[type="reset"] {
                background-color: #000080; /* Dark blue background for buttons */
                color: white;
                border: none;
                padding: 10px 20px;
                margin: 5px;
                border-radius: 4px;
                cursor: pointer;
            }
            input[type="submit"]:hover, input[type="reset"]:hover {
                background-color: #003366; /* Darker blue on hover */
            }
        </style>
    </head>
    <body>
        <table>
            <form method="post">
            <tr>
                <th id="mainHeading" colspan="2">Flight</th>
            </tr>
            <tr>
                <th>Flight No</th>
                <td><input type="text" name="flightNo"></td>
            </tr>
            <tr>
                <th>Flight Name</th>
                <td><input type="text" name="flightName"></td>
            </tr>
            <tr>
                <th>From City</th>
                <td><input type="text" name="fromCity"></td>
            </tr>
            <tr>
                <th>To City</th>
                <td><input type="text" name="toCity"></td>
            </tr>
            <tr>
                <th>Date</th>
                <td><input type="text" name="date"></td>
            </tr>
            <tr>
                <th>Time</th>
                <td><input type="text" name="time"></td>
            </tr>
            <tr>
                <th>Travel Duration</th>
                <td><input type="text" name="travelDuration"></td>
            </tr>
            <tr>
                <th>Airport Name</th>
                <td><input type="text" name="airportName"></td>
            </tr>
            <tr>
                <th>Ticket Price</th>
                <td><input type="text" name="ticketPrice"></td>
            </tr>
            <tr>
                <th>Description</th>
                <td><input type="text" name="description"></td>
            </tr>
            <tr>
                <td></td>
                <td>
                    <input type="submit" value="Save"> 
                    <input type="reset" value="Reset">
                </td>
            </tr>
            </form>
        </table>
        <%  
            String flightNo=null,flightName=null,fromCity=null,toCity=null,date=null,time=null;
            String airportName=null,description=null,td=null,tp=null;
            flightNo=request.getParameter("flightNo");
            flightName=request.getParameter("flightName");
            fromCity=request.getParameter("fromCity");
            toCity=request.getParameter("toCity");
            date=request.getParameter("date");
            time=request.getParameter("time");
            td=request.getParameter("travelDuration");
            airportName=request.getParameter("airportName");
            tp=request.getParameter("ticketPrice");
            description=request.getParameter("description");
            if(flightNo!=null && flightName!=null && fromCity!=null && toCity!=null && date!=null && time!=null 
             && airportName!=null && description!=null && td!=null && tp!=null){
                int travelDuration=Integer.parseInt(td);
                int ticketPrice=Integer.parseInt(tp);
                FlightModel fm=new FlightModel();
                fm.setFlightNo(flightNo);
                fm.setFlightName(flightName);
                fm.setFromCity(fromCity);
                fm.setToCity(toCity);
                fm.setDate(date);
                fm.setTime(time);
                fm.setTravelDuration(travelDuration);
                fm.setAirportName(airportName);
                fm.setTicketPrice(ticketPrice);
                fm.setDescription(description);
                FlightDao fd=new FlightDao();
                if(fd.inserFlightData(fm)==1)
                    out.println("inserted");
                else
                    out.println("not inserted");
            }
        %>
    </body>
</html>
