<%@page import="java.util.ArrayList"%>
<%@page import="Model.FlightBookingModel"%>
<%@page import="DAO.BookingDao"%>
<%@page import="DAO.FlightDao"%>
<%@page import="Model.FlightModel"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Book Flight Page</title>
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
            <form method="post" action="bookingDetails.jsp">            
            <tr>
                <th>Flight No.</th>
                <th>Flight Name </th>
                <th>From City</th>
                <th>To City</th>
                <th>Date</th>
                <th>Time</th>
                <th>Airport Name</th>
                <th>Ticket Price</th>
                <th>Book</th>
            </tr>
            <%  
                FlightDao bd=new FlightDao();
                ArrayList<FlightModel> arr=new ArrayList<>();
                arr=bd.searchAllData();
                for(FlightModel f:arr){
                     String flightNo, flightName, fromCity, toCity, date, time, airportName;
                     int ticketPrice;
                     flightNo = f.getFlightNo();
                            flightName = f.getFlightName();
                            fromCity = f.getFromCity();
                            toCity = f.getToCity();
                            date = f.getDate();
                            time = f.getTime();
                            airportName = f.getAirportName();
                            ticketPrice = f.getTicketPrice();
                    
                    out.println("<tr>");
                            
                            out.println("<td>" + flightNo + "</td>");
                            out.println("<td>" + flightName + "</td>");
                            out.println("<td>" + fromCity + "</td>");
                            out.println("<td>" + toCity + "</td>");
                            out.println("<td>" + date + "</td>");
                            out.println("<td>" + time + "</td>");
                            out.println("<td>" + airportName + "</td>");
                            out.println("<td>" + ticketPrice + "</td>");
                            out.println("<td><input type='submit' value='Book'></td>");
                            out.println("</tr>");
                }
            %>
            </form>
        </table>
    </body>
</html>
