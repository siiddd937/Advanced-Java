<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<%  response.setHeader("Cache-Control", "no-cache,no-store,must-revalidate"); //HTTP 1.1 works for our project on jsp pages
//response.setHeader("Pragma", "no-cache");//HTTP1.0
//response.setHeader("Expires", "0");//Proxises
	%>

<div class="form-container">


<!-- Error Message Area -->
<div class="error" id="loginError"> <!-- dynamically filled --> </div>

<h2>Login</h2>
<form action="Login_form" method="post">
<div class="input-group">
<label>Email</label>
<input type="email" name="user_email" required>
</div>


<div class="input-group">
<label>Password</label>
<input type="password" name="user_password" required>
</div>


<button type="submit" value="Login" class="btn">Login</button>
</form>


<p class="switch">Don't have an account? <a href="Demo_Registration_Page.jsp">Register</a></p>
</div>
</body>
</html>
