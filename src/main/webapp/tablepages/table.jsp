<%--
  Created by IntelliJ IDEA.
  User: Windows
  Date: 3/24/2026
  Time: 2:24 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page import="java.util.List" %>
<%@ page import="cs.khpi.kn223a.webjava_lab14_nys.entity.Employee" %>
<%@ page import="cs.khpi.kn223a.webjava_lab14_nys.entity.EmployeeList" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    List<Employee> employees = EmployeeList.getInstance();
%>

<!DOCTYPE html>
<html>
<head>
    <title>NYS - Lab1_4 - JSP Table</title>
    <style>
        TABLE {
            width: 600px; /* Table width */
            border: 2px solid black; /* Frame around the table */
        }

        TD, TH {
            padding: 3px; /* Margins around cell contents */
            border: 2px solid black; /* Frame around the table */
        }

        TH {
            text-align: left; /* Left alignment */
            background-color: white; /* Background color */
            color: blue; /* Text color */
        }
    </style>
</head>
<body>
<%
    out.println("<br><a href='" + request.getContextPath() + "/show_main'>To START</a>");

    out.println("<br>");
    out.println("<br>");
    out.println("<table>");
    out.println("<tr>");
    out.println("<th>Name</th>");
    out.println("<th>Birthday</th>");
    out.println("<th>Gender</th>");
    out.println("<th>PL</th>");
    out.println("<th>Salary</th>");
    out.println("</tr>");

    for (Employee e : employees) {
        out.println("<tr>");
        out.println("<td>" + e.getName() + "</td>");
        out.println("<td>" + e.getBirthdayAsString() + "</td>");
        out.println("<td>" + e.getGenderAsString() + "</td>");
        out.println("<td>" + e.getProgramLanguage() + "</td>");
        out.println("<td>" + e.getSalaryCurrencyAsString() + "</td>");
        out.println("</tr>");
    }

    out.println("</table>");
%>
</body>
</html>