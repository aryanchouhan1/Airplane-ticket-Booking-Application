<%-- 
    Document   : Header.jsp
    Created on : Aug 10, 2024, 12:42:12 PM
    Author     : aryan
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Airline Ticket Booking</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
        }
        .header {
            background-color: black;
            color: white;
            padding: 10px 20px;
            display: flex;
            align-items: center;
        }
        .header h1 {
            margin: 0;
        }
        .nav-links {
            list-style: none;
            padding: 0;
            display: flex;
        }
        .nav-links li {
            margin-left: 20px;
        }
        .nav-links a {
            color: white;
            text-decoration: none;
            font-size: 16px;
        }
        .nav-links a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <header class="header">
        <h2>Airline Ticket Booking</h2>
        <ul class="nav-links">
            <li><a href="WelcomeUser.jsp">Home</a></li>
            <li><a href="bookFlight.jsp">Flight</a></li>
            <li><a href="signIn.jsp">Login</a></li>
        </ul>
    </header>
    <!-- Content goes here -->
</body>
</html>
