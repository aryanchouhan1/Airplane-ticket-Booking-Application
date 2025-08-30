<%@page import="DAO.RegistrationDao"%>
<%@page import="Model.UserModel"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>registration JSP Page</title>
    </head>
    <body>
        <h1>Registration</h1>
        <table border="1">
            <form method="post">
                <tr>
                    <th>First Name*</th>
                    <td><input type="text" name="fName"></td>
                </tr>
                <tr>
                    <th>Last Name*</th>
                    <td><input type="text" name="lName"></td>
                </tr>
                <tr>
                    <th>Login Id*</th>
                    <td><input type="text" name="loginId"></td>
                </tr>
                <tr>
                    <th>Password*</th>
                    <td><input type="text" name="pass"></td>
                </tr>
                <tr>
                    <th>Confirm Password*</th>
                    <td><input type="text" name="cPass"></td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <input type="submit" value="SignUp">
                        or
                        <input type="reset" value="Reset">
                    </td>
                </tr>
            </form>
        </table>
        <%
            String fName,lName,loginId,pass,cPass;
            fName=request.getParameter("fName");
            lName=request.getParameter("lName");
            loginId=request.getParameter("loginId");
            pass=request.getParameter("pass");
            cPass=request.getParameter("cPass");
            if(fName!=null && lName!=null && loginId!=null && pass!=null && cPass!=null){
                UserModel u1=new UserModel();
                u1.setfName(fName);
                u1.setlName(lName);
                u1.setLoginId(loginId);
                u1.setPass(pass);
                u1.setcPass(cPass);
                RegistrationDao rd=new RegistrationDao();
                if(rd.insertUser(u1)==1){
                    out.println("record inserted");
                }
                else{
                    out.println("record not inserted");
                }
            }
        %>
        
    </body>
</html>
