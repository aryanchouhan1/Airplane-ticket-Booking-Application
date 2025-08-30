<%-- 
    Document   : flightReport
    Created on : Aug 28, 2024, 11:32:33 AM
    Author     : aryan
--%>

<%@page import="java.util.ArrayList"%>
<%@page import="Model.FlightModel"%>
<%@page import="DAO.FlightDao"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Flight Report</title>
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
        <script>
            // Function to toggle all checkboxes
            function toggleAllCheckboxes(selectAllCheckbox) {
                const checkboxes = document.querySelectorAll('.local-checkbox');
                checkboxes.forEach((checkbox) => {
                    checkbox.checked = selectAllCheckbox.checked;
                });
            }



            function EditAction() {
                
            }

            function AddNewAction() {
                window.location.href = "addFlight.jsp";  
            }

            function DeleteAction() {
                                
            }
        </script>

    </head>
    <body>
        <div class="container">
            <h1>Flight List</h1>
            <hr>
            <form method="post">
                Flight Name<input type="text" name="fname" placeholder="Search By Name">
                Flight No.<input type="text" name="fno" placeholder="Search By Number">
                <input type="submit" value="Search">
            </form>
            <table>
                <tr>
                    <th><div class="checkbox-group">
                            <input type="checkbox" id="selectAll" onclick="toggleAllCheckboxes(this)"> 
                            <label for="selectAll">Select All</label>
                        </div>
                    </th>
                    <th>Flight No.</th>
                    <th>Flight Name</th>
                    <th>From City</th>
                    <th>To City</th>
                    <th>Date</th>
                    <th>Time</th>
                    <th>Airport Name</th>
                    <th>Ticket Price</th>
                    <th>Edit</th>
                </tr>
                <%  String fname = null;
                    fname = request.getParameter("fname");
                    String fno = null;
                    fno=request.getParameter("fno");
                    FlightDao fd = new FlightDao();
                    ArrayList<FlightModel> fm = new ArrayList<>();
                    if (fname == null && fno == null) {
                        fm = fd.searchAllData();
                    } else if (fname != null && fno != null) {
                        fm = fd.searchByFlightNoAndName(fno, fname);
                    } else if (fno == null && fname != null) {
                        fm = fd.searchByFlightName(fname);
                    } else {
                        fm = fd.searchByFlightNo(fno);
                    }
                    for (FlightModel f : fm) {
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
                        out.println("<td><input type='checkbox' name='flight' class='local-checkbox'></td>");
                        out.println("<td>" + flightNo + "</td>");
                        out.println("<td>" + flightName + "</td>");
                        out.println("<td>" + fromCity + "</td>");
                        out.println("<td>" + toCity + "</td>");
                        out.println("<td>" + date + "</td>");
                        out.println("<td>" + time + "</td>");
                        out.println("<td>" + airportName + "</td>");
                        out.println("<td>" + ticketPrice + "</td>");
                        out.println("<td><input type='button' onclick='EditAction()' value='Edit'></td>");
                        out.println("</tr>");
                    }
                %>
            </table>
            <div class="actions">
                <input type="button" onclick="AddNewAction()" value="New">
                <input type="button" onclick="DeleteAction()" value="Delete">
            </div>
        </div>
    </body>
</html>
