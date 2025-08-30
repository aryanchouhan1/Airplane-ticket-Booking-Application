<%@page import="Model.FlightBookingModel"%>
<%@page import="DAO.BookingDao"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Booking details Page</title>
        <style>
            body {
                background-color: #f0f8ff; /* Light blue background */
                font-family: Arial, sans-serif;
            }
            table {
                margin: auto;
                border-collapse: collapse;
                width: 50%;
                color: black;
                background-color: #e6f7ff; /* Lighter blue for the table */
            }
            th, td {
                padding: 15px;
                text-align: left;
                border-bottom: 1px solid #ddd;
            }
            th {
                background-color: #4a90e2; /* Blue color for headers */
                color: white;
            }
            input[type="text"] {
                width: 100%;
                padding: 8px;
                margin: 5px 0;
                box-sizing: border-box;
                border: 2px solid #4a90e2;
                border-radius: 4px;
            }
            input[type="submit"] {
                background-color: #4a90e2; /* Blue submit button */
                color: white;
                padding: 10px 20px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
            }
            input[type="submit"]:hover {
                background-color: #357ab8; /* Darker blue on hover */
            }
        </style>
    </head>
    <body>
        <table>
            <form method="post">
                <tr>
                    <th>Flight Name </th>
                    <td><input type="text" name="fname"></td>
                </tr>
                <tr>
                    <th>User Name </th>
                    <td><input type="text" name="uname"></td>
                </tr>
                <tr>
                    <th>Mobile No</th>
                    <td><input type="text" name="mobileNo"></td>
                </tr>
                <tr>
                    <th>Date </th>
                    <td><input type="text" name="date"></td>
                </tr>
                <tr>
                    <th>Email id</th>
                    <td><input type="text" name="email"></td>
                </tr>
                <tr>
                    <th>No Of Person</th>
                    <td><input type="text" name="nop"></td>
                </tr>
                <tr>
                    <th>Ticket Price </th>
                    <td><input type="text" name="ticketPrice"></td>
                </tr>
                <tr>
                    <th>Final Ticket Price </th>
                    <td><input type="text" name="finalTicketPrice"></td>
                </tr>
                <tr>
                    <td></td>
                    <td><input type="submit" value="Book"></td>
                </tr>
            </form>
        </table>
        <%
            
            String flightName = null, userName = null, date = null, email = null, mobileNo = null, noOfPerson = null, ticketPrice = null, finalTicketPrice = null;
            flightName=request.getParameter("fname");
            userName=request.getParameter("uname");
            mobileNo=request.getParameter("mobileNo");
            date=request.getParameter("date");     
            email=request.getParameter("email");
            noOfPerson=request.getParameter("nop");
            ticketPrice=request.getParameter("ticketPrice");
            finalTicketPrice=request.getParameter("finalTicketPrice");
            if(flightName != null && userName != null && date != null && email != null && mobileNo != null && noOfPerson != null && ticketPrice != null && finalTicketPrice != null){
                BookingDao bd=new BookingDao();
                FlightBookingModel fbm=new FlightBookingModel();
                fbm.setFlightName(flightName);
                fbm.setUserName(userName);
                fbm.setDate(date);
                fbm.setEmail(email);
                fbm.setMobileNo(mobileNo);
                fbm.setNoOfPerson(Integer.parseInt(noOfPerson));
                fbm.setTicketPrice(Integer.parseInt(ticketPrice));
                fbm.setTicketPrice(Integer.parseInt(finalTicketPrice));
                if(bd.inserFlightData(fbm)>0){
                    out.println("booking completed");
                }
                else{
                    out.println("Something went wronge");
                }
            }
        %>
    </body>
</html>
