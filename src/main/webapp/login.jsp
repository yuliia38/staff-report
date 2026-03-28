<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>JSP - Login</title>
</head>
<body>
<h1><%= "Login in system" %>
</h1>
<br/>
<form action="login_check" method="post">
    <table>
        <tr>
            <td><b>Username</b></td>
            <td><input type="text" name="username" required></td>
        </tr>
        <tr>
            <td><b>Password</b></td>
            <td><input type="password" name="password" required></td>
        </tr>
    </table>
    <br>
    <button type="submit">Go to tasks</button>
</form>
<br/>
</body>
</html>