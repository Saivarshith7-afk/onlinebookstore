<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.BookDAO,model.Book" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Book</title>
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

        .container {
            max-width: 600px;
            margin: 20px auto;
            padding: 30px;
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
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 16px;
        }

        input[type="text"]:focus, input[type="number"]:focus {
            border-color: #4CAF50;
            outline: none;
        }

        button[type="submit"] {
            padding: 12px;
            font-size: 16px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        button[type="submit"]:hover {
            background-color: #45a049;
        }

        .back-button {
            display: inline-block;
            margin-top: 20px;
            text-decoration: none;
            background-color: #007BFF;
            color: white;
            padding: 10px 15px;
            border-radius: 5px;
        }

        .back-button:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
<%@ include file="backButton.jsp" %>

    <div class="container">
        <h1>Update Book</h1>

        <%
            // Get bookId from request parameters
            String bookIdParam = request.getParameter("bookId");
            if (bookIdParam != null) {
                try {
                    int bookId = Integer.parseInt(bookIdParam);
                    BookDAO bookDAO = new BookDAO();
                    Book book = bookDAO.getBookById(bookId);
                    
                    if (book != null) {
        %>
        
        <form action="UpdateBookServlet" method="post">
            <!-- Book ID -->
            <input type="hidden" name="book_id" value="<%= book.getId() %>" />
            
            <!-- Book Title -->
            <label for="title">Title:</label>
            <input type="text" id="title" name="title" value="<%= book.getTitle() %>" required />
            
            <!-- Book Author -->
            <label for="author">Author:</label>
            <input type="text" id="author" name="author" value="<%= book.getAuthor() %>" required />
            
            <!-- Book Price -->
            <label for="price">Price:</label>
            <input type="number" id="price" name="price" step="0.01" value="<%= book.getPrice() %>" required />
            
            <!-- Book Stock -->
            <label for="stock">Stock:</label>
            <input type="number" id="stock" name="stock" value="<%= book.getStock() %>" required />
            
            <!-- Submit Button -->
            <button type="submit">Update Book</button>
        </form>
        
        <% 
                    } else {
                        out.println("<p>Book not found.</p>");
                    }
                } catch (NumberFormatException e) {
                    out.println("<p>Invalid book ID format.</p>");
                }
            } else {
                out.println("<p>Book ID is missing in the request.</p>");
            }
        %>

        <!-- Back Button -->
        <a href="bookManagement.jsp" class="back-button">Back to Book List</a>
    </div>

</body>
</html>
