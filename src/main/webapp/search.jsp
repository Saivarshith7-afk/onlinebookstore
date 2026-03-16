<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>
<%@ page import="model.Book, java.util.List" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Search Books</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #fff0f5;
            color: #333;
        }

        h2 {
            text-align: center;
            color: #d63384;
            padding: 20px 0;
        }

        form {
            max-width: 600px;
            margin: 0 auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
        }

        input[type="text"], input[type="number"] {
            width: calc(100% - 20px);
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }

        .buttons-container {
            display: flex;
            justify-content: space-between;
            margin-top: 10px;
        }

        .buttons-container button {
            background-color: #ff80aa;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
            width: 48%;
        }

        .buttons-container button:hover {
            background-color: #d63384;
        }

        h3 {
            text-align: center;
            margin-top: 40px;
            color: #333;
        }

        table {
            width: 80%;
            margin: 20px auto;
            border-collapse: collapse;
            background-color: #fff;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        th, td {
            padding: 12px 15px;
            text-align: center;
            border: 1px solid #ddd;
        }

        th {
            background-color: #ffe4e9;
            color: #d63384;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        .message, .error {
            text-align: center;
            color: #333;
            padding: 10px;
            font-size: 16px;
        }

        .message {
            color: #4CAF50;
        }

        .error {
            color: #e74c3c;
        }
    </style>
</head>
<body>
<%@ include file="backButton.jsp" %>
    <h2>Search Books</h2>
    <form action="searchBook" method="get">
        <label for="title">Title:</label>
        <input type="text" name="title" id="title">
        
        <label for="author">Author:</label>
        <input type="text" name="author" id="author">
        
        <label for="price">Price:</label>
        <input type="number" step="0.01" name="price" id="price">
        
        <div class="buttons-container">
            <button type="button" onclick="location.href='home.jsp'">Back</button>
            <button type="submit">Search</button>
        </div>
    </form>

    <h3>Search Results:</h3>
    <div class="error">
        <% 
            String error = (String) request.getAttribute("error");
            if (error != null) { 
        %>
            <%= error %>
        <% 
            } 
        %>
    </div>
    
    <div class="message">
        <% 
            String message = (String) request.getAttribute("message");
            if (message != null) { 
        %>
            <%= message %>
        <% 
            } 
        %>
    </div>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Title</th>
                <th>Author</th>
                <th>Price</th>
                <th>Stock</th>
            </tr>
        </thead>
        <tbody>
            <% 
                List<Book> books = (List<Book>) request.getAttribute("books");
                if (books != null && !books.isEmpty()) {
                    for (Book book : books) { 
            %>
                <tr>
                    <td><%= book.getId() %></td>
                    <td><%= book.getTitle() %></td>
                    <td><%= book.getAuthor() %></td>
                    <td><%= book.getPrice() %></td>
                    <td><%= book.getStock() %></td>
                </tr>
            <% 
                    } 
                } else if (error == null) { 
            %>
                <tr>
                    <td colspan="5">No books found.</td>
                </tr>
            <% 
                } 
            %>
        </tbody>
    </table>
</body>
</html>
