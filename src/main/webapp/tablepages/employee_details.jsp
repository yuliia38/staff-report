<%--
  Created by IntelliJ IDEA.
  User: Windows
  Date: 3/24/2026
  Time: 2:24 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>NYS Lab1_4 - Employee info</title>
</head>
<style>
    .centered {
        display: flex;
        flex-direction: column;
        align-items: center;
        text-align: center;
    }
    h1 {
        font-family: "Arial Black";
        font-size: 24px;
    }
    label {
        font-style: italic;
        font-family: "Arial Black";
        font-size: 16px;
    }
    input {
        font-family: "Arial";
        font-size: 16px;
    }
</style>
<body>
<div class="centered">
    <h1>DETAILED INFO</h1>
    <!--        Code for show values of record -->
    <p><label for="name_empl"> Employee name </label>
        <input type="text" id="name_empl" value="${empl.name}" readonly/>
    </p>
    <p><label for="birthday"> Date of birthday </label>
        <input type="text" id="birthday" value="${empl.birthdayAsString}" readonly/>
    </p>
    <p><label for="gender"> Gender </label>
        <input type="text" id="gender" value="${empl.genderAsString}" readonly/>
    </p>
    <p><label for="prog_lang"> Programming language </label>
        <input type="text" id="prog_lang" value="${empl.programLanguageAsString}" readonly/>
    </p>
    <p><label for="salary"> Salary </label>
        <input type="text" id="salary" value="${empl.salaryCurrencyAsString}" readonly/>
    </p>
    <!--  Link for back to employees     -->
    <a href="${pageContext.request.contextPath}/show_table_jstl">Back to employees</a>
</div>
</body>
</html>

