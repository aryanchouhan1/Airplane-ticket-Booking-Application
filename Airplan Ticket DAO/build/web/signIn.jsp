<%@page import="DAO.RegistrationDao"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>SignIn JSP Page</title>
        <style>
            body {
                background-color: #f4f7f6; /* Light background color */
                font-family: 'Arial', sans-serif;
                color: #333;
            }
            h1 {
                text-align: center;
                color: #4a90e2; /* Blue for the heading */
            }
            table {
                margin: auto;
                border-collapse: collapse;
                width: 40%;
                background-color: #ffffff; /* White background for the form */
                border: 1px solid #ddd;
                padding: 20px;
                box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
            }
            th, td {
                padding: 10px;
                text-align: left;
            }
            th {
                background-color: #4a90e2; /* Blue color for header */
                color: white;
                font-weight: normal;
            }
            input[type="text"], input[type="password"] {
                width: 100%;
                padding: 8px;
                margin: 5px 0;
                box-sizing: border-box;
                border: 2px solid #ccc;
                border-radius: 4px;
            }
            input[type="submit"], input[type="button"] {
                background-color: #4a90e2; /* Blue buttons */
                color: white;
                padding: 10px 20px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
                margin-right: 10px;
            }
            input[type="submit"]:hover, input[type="button"]:hover {
                background-color: #357ab8; /* Darker blue on hover */
            }
            td {
                text-align: right;
            }
        </style>
    </head>
    <body>
        <h1>Login</h1>
        <table border="1">
            <form method="post" action="Welcome.jsp">
                <tr>
                    <th>Login Id</th>
                    <td><input type="text" name="loginId"></td>
                </tr>
                <tr>
                    <th>Password</th>
                    <td><input type="password" name="pass"></td>
                </tr>
                <tr>
                    <td></td>
                    <td><input type="submit" value="SignIn"> or <input type="button" value="Create Account"></td>
                </tr>
            </form>
        </table>
        <%
            String loginId=request.getParameter("loginId");
            String pass=request.getParameter("pass");
            if(loginId!=null && pass!=null){
                RegistrationDao rd=new RegistrationDao();
                if(rd.checkUser(loginId,pass)==1)
                   out.println("you are correct user");
                else
                   out.println("you are not a correct user");
            }
        %>
    </body>
</html>