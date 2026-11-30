<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Exercise 08-09</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style/092.css" type="text/css"/>
</head>
<body>
    <h1>Checkout isn't finished yet</h1>
    <p>Click on the browser's Back button to continue.</p>

    <form action="${pageContext.request.contextPath}/home" method="get">
        <button id="back" class="btn" type="submit">Back</button>
    </form>
</body>
</html>