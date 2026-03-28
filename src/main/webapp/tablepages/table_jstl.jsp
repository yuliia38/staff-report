<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<!-- https://htmlbook.ru/content/tablitsa-s-ramkoy -->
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
<html>
<head>
    <title>NYS Lab1_4 - JSP+EL+JSTL</title>
</head>
<body>
<h1>Hello, JSP+EL+JSTL!</h1>
<br>
<br>
<a href="${pageContext.request.contextPath}/show_main">To START</a>
<table>
    <tr>
        <th>Name</th>
        <th>Birthday</th>
        <th>Gender</th>
        <th>PL</th>
        <th>Salary</th>
        <th>Actions</th>
    </tr>
    <%-- Line with filling depending on the Category: VIP - highlighted --%>
    <c:forEach var="empl" items="${mylist}">
        <td><c:out value="${empl.name}"></c:out></td>
        <td><c:out value="${empl.getBirthdayAsString()}"></c:out></td>
        <%-- Cell with filling depending on the gender --%>
        <c:if test="${empl.gender == true}">
            <td>male</td>
        </c:if>
        <c:if test="${empl.gender == false}">
            <td style="background:hotpink">female</td>
        </c:if>

        <c:if test="${empl.programLanguageAsString == 'Java'}">
            <td style="background-color: lightgreen;">
                <c:out value="${empl.programLanguageAsString}"/>
            </td>
        </c:if>
        <c:if test="${empl.programLanguageAsString != 'Java'}">
            <td>
                <c:out value="${empl.programLanguageAsString}"/>
            </td>
        </c:if>
        <td>
            <fmt:setLocale value="sq_AL"/>
            <fmt:formatNumber value="${empl.salary}" type="currency"/>
        </td>
        <td>
            <form action="empl_details" method="GET">
                <input hidden="hidden" name="empl_id" value="${empl.id}">
                <button type="submit"> DETAILS </button>
            </form>
        </td>
        </tr>
    </c:forEach>
</table>
</body>
</html>
