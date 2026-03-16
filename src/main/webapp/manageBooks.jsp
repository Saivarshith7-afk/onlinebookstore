<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.Book" %>
<%@ page import="dao.BookDAO" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Books</title>
    <style>
        /* Global Styles */
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f4f7f6;
            margin: 0;
            padding: 0;
        }

        h1 {
            text-align: center;
            color: #333;
            margin-top: 30px;
        }

        h2 {
            color: #444;
            font-size: 24px;
            margin-bottom: 15px;
            text-align: center;
        }

        .container {
            max-width: 1200px;
            margin: 20px auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .action-buttons {
            display: flex;
            justify-content: space-around;
            margin-bottom: 20px;
        }

        .action-buttons form {
            margin: 0;
        }

        .action-buttons button {
            padding: 10px 20px;
            font-size: 16px;
            background-color: #ff80aa;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .action-buttons button:hover {
            background-color: #d63384;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th,
        td {
            padding: 12px;
            text-align: left;
            border: 1px solid #ddd;
        }

        th {
            background-color: #ff9ac2;
            color: white;
        }

        td {
            background-color: #f9f9f9;
        }

        td a {
            color: #007BFF;
            text-decoration: none;
            font-weight: bold;
        }

        td a:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>
<%@ include file="backButton.jsp" %>

    <div class="container">
        <h1>Book Management</h1>

        <!-- Action Buttons for Add, Update, and Remove -->
        <div class="action-buttons">
            <form action="addBook.jsp" method="get">
                <button type="submit">Add New Book</button>
            </form>
            <form action="updateBook.jsp" method="get">
                <button type="submit">Update Book</button>
            </form>
            <form action="removeBook.jsp" method="get">
                <button type="submit">Remove Book</button>
            </form>
        </div>

        <h2>Available Books</h2>

        <!-- Display list of books -->
        <table>
            <tr>
                <th>ID</th>
                <th>Title</th>
                <th>Author</th>
                <th>Price</th>
                <th>Stock</th>
                <th>Actions</th>
            </tr>

            <% 
                // Retrieve all books from the BookDAO
                List<Book> books = BookDAO.getAllBooks();
                for (Book book : books) {
            %>
            <tr>
                <td><%= book.getId() %></td>
                <td><%= book.getTitle() %></td>
                <td><%= book.getAuthor() %></td>
                <td><%= book.getPrice() %></td>
                <td><%= book.getStock() %></td>
                <td>
                    <!-- Action links for Edit and Delete -->
                    <a href="updateBook.jsp?id=<%= book.getId() %>">Edit</a> |
                    <a href="removeBook.jsp?id=<%= book.getId() %>">Delete</a>
                </td>
            </tr>
            <%  
                }
            %>
        </table>
    </div>

</body>

</html>
