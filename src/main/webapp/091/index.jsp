<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Exercise 08-09</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style/091.css" type="text/css"/>
</head>
<body>

    <h1>List of albums</h1>

    <c:if test="${cookie.firstNameCookie.value != null}">
        <p>
            Welcome back,
            <c:out value="${cookie.firstNameCookie.value}"/>
        </p>
    </c:if>

    <p>
        <a href="${pageContext.request.contextPath}/home/091?action=checkUser&amp;productCode=8601">
            86 (the band) - True Life Songs and Pictures
        </a><br>

        <a href="${pageContext.request.contextPath}/home/091?action=checkUser&amp;productCode=pf01">
            Paddlefoot - The First CD
        </a><br>

        <a href="${pageContext.request.contextPath}/home/091?action=checkUser&amp;productCode=pf02">
            Paddlefoot - The Second CD
        </a><br>

        <a href="${pageContext.request.contextPath}/home/091?action=checkUser&amp;productCode=jr01">
            Joe Rut - Genuine Wood Grained Finish
        </a>
    </p>

    <form action="${pageContext.request.contextPath}/home" method="get">
        <button id="back" class="btn" type="submit">Back</button>
    </form>

</body>
</html>
