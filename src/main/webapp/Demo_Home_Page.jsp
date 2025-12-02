<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!-- HOME PAGE WITH PRODUCTS -->
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Home - E-commerce</title>
<link rel="stylesheet" href="style.css">
</head>
<body>

<%  response.setHeader("Cache-Control", "no-cache,no-store,must-revalidate"); //HTTP 1.1 works for our project on jsp pages
//response.setHeader("Pragma", "no-cache");//HTTP1.0
//response.setHeader("Expires", "0");//Proxises
	%>
	
<header>
<nav>
<a href="Demo_Profile_Page.jsp">Profile</a>
<a href="Demo_AboutUS.jsp">About Us</a>

</nav>
</header>


<h2 class="title">Our Products</h2>


<section class="products">
<div class="product-card">
<img src="https://via.placeholder.com/150" alt="Product 1">
<h3>Smart Watch</h3>
<p>₹1,999</p>
<button>Add to Cart</button>
</div>


<div class="product-card">
<img src="https://via.placeholder.com/150" alt="Product 2">
<h3>Wireless Earbuds</h3>
<p>₹899</p>
<button>Add to Cart</button>
</div>


<div class="product-card">
<img src="https://via.placeholder.com/150" alt="Product 3">
<h3>Bluetooth Speaker</h3>
<p>₹1,299</p>
<button>Add to Cart</button>
</div>


<div class="product-card">
<img src="https://via.placeholder.com/150" alt="Product 4">
<h3>Backpack</h3>
<p>₹499</p>
<button>Add to Cart</button>
</div>
</section>
</body>
</html>