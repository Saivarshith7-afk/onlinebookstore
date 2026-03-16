<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add New Book</title>
    
    <style>
        /* Global Styles */
        body {
            font-family: 'Arial', sans-serif;
            background-color: #fff0f5;
            margin: 0;
            padding: 0;
        }

        h2 {
            text-align: center;
            color: #333;
            margin-top: 30px;
        }

        .container {
            max-width: 500px;
            margin: 20px auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        form {
            display: flex;
            flex-direction: column;
        }

        label {
            margin-bottom: 8px;
            font-weight: bold;
            color: #333;
        }

        input[type="text"], input[type="number"] {
            width: 80%; /* Smaller width */
            padding: 8px;
            margin-bottom: 15px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
        }

        input[type="text"]:focus, input[type="number"]:focus {
            border-color: #ff80aa;
            outline: none;
        }

        button[type="submit"] {
            width: 50%;
            padding: 10px;
            font-size: 14px;
            background-color: #ff80aa;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
            align-self: center;
        }

        button[type="submit"]:hover {
            background-color: #d63384;
        }

        .back-button {
            display: inline-block;
            margin-top: 20px;
            text-decoration: none;
            background-color: #ff9ac2;
            color: white;
            padding: 8px 12px;
            border-radius: 5px;
            text-align: center;
            width: 50%; /* Same width as submit button */
            align-self: center;
        }

        .back-button:hover {
            background-color: #ff6ea9;
        }

    </style>
</head>

<body>
<%@ include file="backButton.jsp" %>
    <h2>Add New Book</h2>
    <div class="container">
        <form action="AddBookServlet" method="post">
            <label for="title">Title:</label>
            <input type="text" id="title" name="title" required>

            <label for="author">Author:</label>
            <input type="text" id="author" name="author" required>

            <label for="price">Price:</label>
            <input type="number" id="price" name="price" step="0.01" required>

            <label for="stock">Stock:</label>
            <input type="number" id="stock" name="stock" required>

            <button type="submit">Add Book</button>
        </form>
        <!-- Back Button -->
        <a href="home.jsp" class="back-button">Back</a>
    </div>
</body>
</html>
