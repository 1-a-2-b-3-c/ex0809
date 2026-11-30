<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Exercise 08-09</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style/091.css" type="text/css"/>
</head>
<body>

  <h1>Cookies</h1>

  <p>Here's a table with all of the cookies that this
  browser is sending to the current server.</p>

  <table>
    <tr>
      <th>Name</th>
      <th>Value</th>
    </tr>

    <c:forEach var="c" items="${cookie}">
      <tr>
        <td><c:out value="${c.value.name}"/></td>
        <td><c:out value="${c.value.value}"/></td>
      </tr>
    </c:forEach>
  </table>

  <p><a href="${pageContext.request.contextPath}/home/091?action=viewAlbums">View list of albums</a></p>

  <p><a href="${pageContext.request.contextPath}/home/091?action=deleteCookies">Delete all persistent cookies</a></p>

</body>
</html>
