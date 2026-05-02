<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Books List</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>

<h2>Books List</h2>

<table border="1">
    <tr>
        <th>ID</th>
        <th>Title</th>
        <th>Genre</th>
        <th>Price</th>
        <th>Year</th>
        <th>Author</th>
        <th>Action</th>
    </tr>

    <c:forEach var="book" items="${books}">
        <tr>
            <td>${book.id}</td>
            <td>${book.title}</td>
            <td>${book.genre}</td>
            <td>${book.price}</td>
            <td>${book.publicationYear}</td>
            <td>${book.author.name}</td>
            <td>
                <a href="/books/edit/${book.id}">Edit</a>
            </td>
        </tr>
    </c:forEach>

</table>

<br>

<a href="/books/add">Add New Book</a>
<br><br>
<a href="/authors/list">Manage Authors</a>

</body>
</html>