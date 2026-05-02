<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Add Author</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>

<h2>Add New Author</h2>

<form action="/authors/save" method="post">

    Name: <input type="text" name="name" required /><br><br>

    Nationality: <input type="text" name="nationality" required /><br><br>

    Email: <input type="email" name="email" required /><br><br>

    <button type="submit">Save Author</button>

</form>

<br>

<a href="/authors/list">Back to Authors List</a>

</body>
</html>