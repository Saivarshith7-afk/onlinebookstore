<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login</title>
    <style>
        body { margin: 0; font-family: Arial, sans-serif; background: linear-gradient(135deg, #ffc0cb, #ffe4e9); color: #333 }
        .container { max-width: 420px; margin: 80px auto; background: #fff; border-radius: 12px; box-shadow: 0 10px 24px rgba(0,0,0,.08); padding: 32px }
        h1 { text-align: center; color: #d63384; margin-bottom: 24px }
        label { display: block; margin: 12px 0 6px 0; font-weight: 600 }
        input { width: 100%; padding: 12px 14px; border: 1px solid #f5b7c8; border-radius: 8px; outline: none }
        input:focus { border-color: #ff80aa; box-shadow: 0 0 0 3px rgba(255,128,170,.15) }
        .actions { margin-top: 20px; display: flex; justify-content: space-between; align-items: center }
        button { width: 100%; padding: 12px; background: linear-gradient(135deg, #ff80aa, #ff9ac2); border: none; color: #fff; font-weight: 700; border-radius: 8px; cursor: pointer }
        button:hover { filter: brightness(0.95) }
        .link { display: block; text-align: center; margin-top: 14px; color: #d63384; text-decoration: none }
        .error { color: #b00020; text-align: center; margin-bottom: 8px }
    </style>
</head>
<body>
<%@ include file="backButton.jsp" %>
<div class="container">
    <h1>Welcome Back</h1>
    <div class="error">
        <% String err = (String) request.getAttribute("errorMessage"); if (err != null) { out.print(err); } %>
    </div>
    <form action="login" method="post">
        <label for="username">Username</label>
        <input id="username" name="username" type="text" required>
        <label for="password">Password</label>
        <input id="password" name="password" type="password" required>
        <div class="actions">
            <button type="submit">Login</button>
        </div>
    </form>
    <a class="link" href="register.jsp">Create an account</a>
</div>
</body>
</html>
