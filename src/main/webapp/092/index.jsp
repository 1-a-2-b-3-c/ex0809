<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Exercise 08-09</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style/092.css" type="text/css"/>
</head>
<body>

<h1>CD list</h1>

<table>
    <tr>
        <th>Description</th>
        <th class="right">Price</th>
        <th>&nbsp;</th>
    </tr>

    <c:forEach var="product" items="${products}">
        <tr>
            <td>
                <c:out value="${product.description}"/>
            </td>

            <td class="right">
                <c:out value="${product.priceCurrencyFormat}"/>
            </td>

            <td>
                <form action="${pageContext.request.contextPath}/home/092/cart" method="post">
                    <input type="hidden" name="productCode"
                           value="<c:out value='${product.code}'/>">
                    <input type="submit" value="Add To Cart">
                </form>
            </td>
        </tr>
    </c:forEach>

</table>

<form action="${pageContext.request.contextPath}/home" method="get">
    <button id="back" class="btn" type="submit">Back</button>
</form>

</body>
</html>
