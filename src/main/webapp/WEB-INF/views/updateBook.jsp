<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Update Book</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>

<h2>Update Book</h2>

<form action="/books/update/${book.id}" method="post">

    Title: <input type="text" name="title" value="${book.title}" required /><br><br>

    Genre: <input type="text" name="genre" value="${book.genre}" required /><br><br>

    Price: <input type="number" step="0.01" name="price" value="${book.price}" required /><br><br>

    Publication Year: <input type="number" name="publicationYear" value="${book.publicationYear}" required /><br><br>

    Author:
    <select name="author.id">
        <c:forEach var="author" items="${authors}">
            <option value="${author.id}" ${author.id == book.author.id ? 'selected' : ''}>
                ${author.name}
            </option>
        </c:forEach>
    </select>

    <br><br>

    <button type="submit">Update Book</button>

</form>
<br>

<a href="/books/list">Back to Book List</a>

</body>
</html>
