<%-- 
    Document   : flightReport
    Created on : Aug 28, 2024, 11:32:33 AM
    Author     : aryan
--%>

<%@page import="DAO.BookingDao"%>
<%@page import="java.util.ArrayList"%>
<%@page import="Model.FlightBookingModel"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Booking List</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                margin: 0;
                padding: 0;
                background-color: #f4f4f4;
                color: #333;
            }
            h1 {
                text-align: center;
                color: #0056b3;
            }
            form {
                margin: 20px auto;
                padding: 10px;
                max-width: 900px;
                background: #fff;
                border-radius: 8px;
                box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            }
            form input[type="text"] {
                padding: 8px;
                margin: 5px 100px 5px 20px;
                border: 1px solid #ccc;
                border-radius: 4px;
            }
            form input[type="submit"] {
                padding: 8px 16px;
                border: none;
                border-radius: 4px;
                background-color: #0056b3;
                color: #fff;
                cursor: pointer;
                font-size: 16px;
            }
            form input[type="submit"]:hover {
                background-color: #004494;
            }
            table {
                width: 100%;
                border-collapse: collapse;
                margin: 20px auto;
                max-width: 1200px;
                background: #fff;
                border-radius: 8px;
                box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            }
            th, td {
                padding: 12px;
                text-align: left;
                border-bottom: 1px solid #ddd;
            }
            th {
                background-color: #0056b3;
                color: #fff;
            }
            tr:nth-child(even) {
                background-color: #f2f2f2;
            }
            tr:hover {
                background-color: #ddd;
            }
            input[type="button"] {
                padding: 10px 20px;
                border: none;
                border-radius: 4px;
                background-color: #0056b3;
                color: #fff;
                cursor: pointer;
                font-size: 16px;
                margin: 5px;
            }
            input[type="button"]:hover {
                background-color: #004494;
            }
            .container {
                width: 90%;
                margin: auto;
                overflow: hidden;
            }
            .actions {
                text-align: center;
                margin: 20px 0;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h1>Booking List</h1>
            <hr>
            <form method="post">
                Flight Name<input type="text" name="fname" placeholder="Search By Name">
                Email id<input type="text" name="uEmail" placeholder="Search By Number">
                <input type="submit" value="Search">
            </form>
            <table>
                <tr>
                    <th>Flight Name</th>
                    <th>User Name </th>
                    <th>Mobile No</th>
                    <th>Book Date</th>
                    <th>Email id</th>
                    <th>No Of Person</th>
                    <th>Ticket Price</th>
                    <th>Final Price</th>
                </tr>
                <%  String fname = null;
                    fname = request.getParameter("fname");
                    String Email = null;
                    Email = request.getParameter("uEmail");
                    BookingDao bd = new BookingDao();
                    ArrayList<FlightBookingModel> fbm =new ArrayList<>();
                    if(fname == null && Email == null) {
                        fbm= bd.searchAllData();
                    }
                    else if(fname != null && Email != null){
                        fbm = bd.searchByFlightNameAndEmail(Email,fname);
                    }
                    else if(Email == null && fname != null){
                        fbm = bd.searchByFlightName(fname);
                    }
                    else{
                        fbm = bd.searchByEmail(Email);
                    }
                    for (FlightBookingModel f : fbm) {
                            String flightName,userName,date,email,mobileNo;
                            int noOfPerson,ticketPrice,finalTicketPrice;
                            flightName = f.getFlightName();
                            userName=f.getUserName();
                            date=f.getDate();
                            email=f.getEmail();
                            mobileNo=f.getMobileNo();
                            noOfPerson=f.getNoOfPerson();
                            ticketPrice = f.getTicketPrice();
                            finalTicketPrice=noOfPerson*ticketPrice;
                            out.println("<tr>");
                            out.println("<td>" + flightName + "</td>");
                            out.println("<td>" + userName + "</td>");
                            out.println("<td>" + mobileNo + "</td>");
                            out.println("<td>" + date + "</td>");
                            out.println("<td>" + email + "</td>");
                            out.println("<td>" + noOfPerson + "</td>");
                            out.println("<td>" + ticketPrice + "</td>");
                            out.println("<td>" + finalTicketPrice + "</td>");
                            out.println("</tr>");
                        }
                %>
            </table>
            <div class="actions">
                <input type="button" value="New">
                <input type="button" value="Delete">
            </div>
        </div>
    </body>
</html>
