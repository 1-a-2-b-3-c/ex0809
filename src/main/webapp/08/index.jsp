<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Exercise 08-09</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style/08.css" type="text/css"/>
</head>
<body>
    <h1>Join our email list</h1>
    <p>To join our email list, enter your name and email address below.</p>

    <form action="${pageContext.request.contextPath}/home/08" method="post">
        <input type="hidden" name="action" value="add">

        <label class="pad_top">Email:</label>
        <input type="email" name="email" value="${requestScope.user.email}"><br>

        <label class="pad_top">First Name:</label>
        <input type="text" name="firstName" value="${requestScope.user.firstName}"><br>

        <label class="pad_top">Last Name:</label>
        <input type="text" name="lastName" value="${requestScope.user.lastName}"><br>

        <label>&nbsp;</label>
        <input type="submit" value="Join Now" class="margin_left">
    </form>

    <p>Current date: ${requestScope.currentDate}</p>

    <h2>First two users in the email list</h2>
    <ul>
        <li>${requestScope.users[0].firstName} ${requestScope.users[0].lastName}
            (${requestScope.users[0].email})</li>
        <li>${requestScope.users[1].firstName} ${requestScope.users[1].lastName}
            (${requestScope.users[1].email})</li>
    </ul>

    <p>Questions? Email ${initParam.email}</p>

    <form action="${pageContext.request.contextPath}/home" method="get">
        <button id="back" class="btn" type="submit">Back</button>
    </form>
</body>
</html>
