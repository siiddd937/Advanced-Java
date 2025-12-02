<%@page import="Demo_Project.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!-- PROFILE PAGE -->
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Profile</title>
<link rel="stylesheet" href="style.css">
</head>
<body>

<% //String name=(String)session.getAttribute("name"); %>
<% 

response.setHeader("Cache-Control", "no-cache,no-store,must-revalidate"); //HTTP 1.1 works for our project on jsp pages
response.setHeader("Pragma", "no-cache");//HTTP1.0
response.setHeader("Expires", "0");//Proxises
	

User user=(User) session.getAttribute("session_users"); %>

<header>
<nav>
<a href="Demo_Home_Page.jsp">Home Page</a>
<a href="Demo_AboutUS.jsp">About Us</a>
<a href="Demo_Login_Page.jsp">Logout</a>
</nav>
</header>


<div class="profile-container">
<h2>Your Profile</h2>
<div class="profile-card">
<p><strong>Name:</strong> <%= user.getName() %></p>
<p><strong>Email:</strong> <%= user.getEmail() %> </p>


</div>
</div>
</body>
</html>