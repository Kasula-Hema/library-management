<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Add Book</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>

<h2>Add New Book</h2>

<form action="/books/save" method="post">

    Title: <input type="text" name="title" required /><br><br>

    Genre: <input type="text" name="genre" required /><br><br>

    Price: <input type="number" step="0.01" name="price" required /><br><br>

    Publication Year: <input type="number" name="publicationYear" required /><br><br>

    Author:
    <select name="author.id" required>
        <c:forEach var="author" items="${authors}">
            <option value="${author.id}">
                ${author.name}
            </option>
        </c:forEach>
    </select>
    <br><br>

    <button type="submit">Save Book</button>

</form>

<br>

<a href="/books/list">Back to Book List</a>

</body>
</html>