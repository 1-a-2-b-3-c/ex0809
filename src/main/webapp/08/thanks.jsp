<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Exercise 08-09</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style/08.css" type="text/css"/>
</head>

<body>
    <h1>Thanks for joining our email list</h1>

    <p>Here is the information that you entered:</p>

    <label>Email:</label>
    <span>${requestScope.user.email}</span><br>

    <label>First Name:</label>
    <span>${requestScope.user.firstName}</span><br>

    <label>Last Name:</label>
    <span>${requestScope.user.lastName}</span><br>

    <p>To enter another email address, click on the Back
    button in your browser or the Return button shown
    below.</p>

    <form action="${pageContext.request.contextPath}/home/08" method="get">
        <input type="submit" value="Return">
    </form>

</body>
</html>
