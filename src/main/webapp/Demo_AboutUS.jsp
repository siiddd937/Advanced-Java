<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>About Us</title>
<link rel="stylesheet" href="style.css">
</head>
<body>

<% 

response.setHeader("Cache-Control", "no-cache,no-store,must-revalidate"); //HTTP 1.1 works for our project on jsp pages
//response.setHeader("Pragma", "no-cache");//HTTP1.0
//response.setHeader("Expires", "0");//Proxises
	%>

<header>
<nav>
<a href="Demo_Home_Page.jsp">Home Page</a>
<a href="Demo_Profile_Page.jsp">Profile Page</a>

</nav>
</header>


<section class="about-section">
<h2>About Us</h2>
<p>We are a modern e-commerce company dedicated to providing quality products at affordable prices. Our mission is to deliver a smooth shopping experience for all our users.</p>
</section>
</body>
</html>