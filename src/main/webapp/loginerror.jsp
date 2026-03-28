<%--
  Created by IntelliJ IDEA.
  User: Windows
  Date: 3/24/2026
  Time: 3:41 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<head>
    <meta charset="UTF-8">
    <title>NYS Lab1_4 - Login Error</title>
    <style>
        h1 {
            color: red;
            font-size: 24px;
        }
        body {
            font-family: Arial, sans-serif;
        }
        .error-box {
            margin-top: 20px;
        }
        .retry-btn {
            margin-top: 20px;
        }
    </style>
</head>
<body>

<h1>AUTHENTIFICATION ERROR</h1>

<div class="error-box">
    <p>
        The login and password entered are not registered in the system:
    </p>
    <ul>
        <li><strong>Login:</strong> ${param.username}</li>
        <li><strong>Password:</strong> ${param.password}</li>
    </ul>
</div>

<div class="retry-btn">
    <form action="${pageContext.request.contextPath}/" method="get">
        <button type="submit">Return to repeat</button>
    </form>
</div>

</body>
</html>
