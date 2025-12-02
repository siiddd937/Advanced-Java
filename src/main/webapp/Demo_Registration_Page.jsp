<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration Form</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<%String error=(String)request.getAttribute("Error_reply"); %> 
<%String success=(String)request.getAttribute("Success_reply"); %> 


<div class="form-container">


<!-- Error Message Area -->
<div class="error" id="registerError"> 
<%=error %>
</div>
<div class="success" id="registerSuccess">"> 
<%=success %>
</div>


<h2>Register</h2>
<form action="RegisterServlet" method="post">
<div class="input-group">
<label>Full Name</label>
<input type="text" name="user_name" required>
</div>


<div class="input-group">
<label>Email</label>
<input type="email" name="user_email" required>
</div>


<div class="input-group">
<label>Password</label>
<input type="password" name="user_password" required>
</div>


<div class="input-group">
<label>Confirm Password</label>
<input type="password" name="user_confirm_password" required>
</div>
 

<button type="submit" class="btn" value="Sign Up">Sign Up</button>
</form>


<p class="switch">Already have an account? <a href="Demo_Login_Page.jsp">Login</a></p>
</div>


</body>
</html>
