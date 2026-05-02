<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
  <head>
    <title>Update Author</title>
    <link rel="stylesheet" href="/css/style.css">
  </head>
  <body>
    <h2>Update Author</h2>

    <form action="/authors/update/${author.id}" method="post">
      Name:
      <input
        type="text"
        name="name"
        value="${author.name}"
        required
      /><br /><br />

      Nationality:
      <input
        type="text"
        name="nationality"
        value="${author.nationality}"
        required
      /><br /><br />

      Email:
      <input
        type="email"
        name="email"
        value="${author.email}"
        required
      /><br /><br />

      <button type="submit">Update Author</button>
    </form>

    <br />

    <a href="/authors/list">Back to Authors List</a>
  </body>
</html>
