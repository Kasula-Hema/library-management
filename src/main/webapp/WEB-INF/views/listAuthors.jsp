<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Authors List</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>

<h2>Authors List</h2>

<table border="1">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Nationality</th>
        <th>Email</th>
        <th>Action</th>
    </tr>

    <c:forEach var="author" items="${authors}">
        <tr>
            <td>${author.id}</td>
            <td>${author.name}</td>
            <td>${author.nationality}</td>
            <td>${author.email}</td>
            <td>
                <a href="/authors/edit/${author.id}">Edit</a>
            </td>
        </tr>
    </c:forEach>

</table>

<br>

<a href="/authors/add">Add New Author</a>

<br><br>

<a href="/books/list">Back to Books</a>

</body>
</html>