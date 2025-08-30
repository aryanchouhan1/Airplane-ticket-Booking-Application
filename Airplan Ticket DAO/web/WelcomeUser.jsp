<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User Welcome Page</title>
        <style>
            body {
                background-image: url('imagebg.jpg');
                background-size: cover;
                background-position: center;
                background-repeat: no-repeat;
            }
             h1 {
                font-size: 5em; 
                color: white; 
                margin-top: 100px;
                margin-left: 70px;
                padding: 0;
            }
        </style>
    </head>
    <body>
        <%@ include file="UserHeader.jsp" %>
        <h1>Welcome <br/> To Online Flight <br/> Booking Platform</h1>
    </body>
</html>
