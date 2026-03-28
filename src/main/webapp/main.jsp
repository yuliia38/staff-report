<%--
  Created by IntelliJ IDEA.
  User: Windows
  Date: 3/24/2026
  Time: 3:32 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Main page</title>
</head>
<body>
<a href="show_table">Show table JSP!|</a>
<a href="show_table_jstl">Show table JSP with JSTL and EL</a>
<h1><%= "Hello, JSP with EL and JSTL" %>
</h1>
<a href="login.jsp">To START (login page)</a>
<h2><%= "Narizhna Yuliia Serhiivna"%></h2>
<br/>
<h3><%= "Task 4"%></h3>
<p><%= "Today: " + java.time.LocalDate.now()%></p>
<br/>
<p>Copyright Julia Narizhna, KN-223a, NTU KhPI, 2026</p>
</body>
</html>
