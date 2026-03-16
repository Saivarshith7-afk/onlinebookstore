<%@ page import="model.Book" %>
<%@ page import="dao.BookDAO" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Management</title>
    <style>
        /* Global styles */
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f7f6;
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        h1 {
            text-align: center;
            color: #333;
            margin-top: 30px;
        }
        
        /* Container for page content */
        .container {
            max-width: 1200px;
            margin: 20px auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        h2 {
            color: #444;
            font-size: 24px;
            margin-bottom: 15px;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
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

        td form {
            display: inline-block;
            margin-right: 10px;
        }

        /* Button styling */
        input[type="submit"] {
            background-color: #4CAF50;
            color: white;
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        input[type="submit"]:hover {
            background-color: #45a049;
        }

        /* Amazing Home button */
        .home-button {
            display: inline-block;
            background-color: #1a73e8;
            color: white;
            padding: 12px 24px;
            font-size: 16px;
            font-weight: bold;
            text-align: center;
            text-decoration: none;
            border-radius: 50px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
            margin-top: 20px;
        }

        .home-button:hover {
            background-color: #1565c0;
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.2);
            transform: translateY(-2px);
        }

        .home-button:active {
            background-color: #0d47a1;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.3);
            transform: translateY(2px);
        }

        .home-button:focus {
            outline: none;
        }
    </style>
</head>
<body>
<%@ include file="backButton.jsp" %>
  <h2>Books in Database</h2>
   
    <%
        BookDAO bookDAO = new BookDAO();
        List<Book> books = bookDAO.getAllBooks();
    %>

    <table border="1">
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Author</th>
            <th>Price</th>
            <th>Stock</th>
            <th>Actions</th>
        </tr>

        <% 
            // Iterate through the list of books and display them in the table
            for (Book book : books) {
        %>
            <tr>
                <td><%= book.getId() %></td>
                <td><%= book.getTitle() %></td>
                <td><%= book.getAuthor() %></td>
                <td><%= book.getPrice() %></td>
                <td><%= book.getStock() %></td>
                <td>
                    <!-- Form for deleting the book -->
 <form action="deleteBook" method="post">
    <input type="hidden" name="book_id" value="<%= book.getId() %>" />
    <button type="submit">Delete</button>
</form>
<a href="updateBook.jsp?bookId=<%= book.getId() %>">Edit</a>


                </td>
            </tr>
        <%
            }
        %>
    </table>
    
    <!-- Home Button -->
    <a href="home" class="home-button">Home</a>

</body>
</html>
