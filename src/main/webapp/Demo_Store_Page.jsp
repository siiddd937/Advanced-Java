<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>E-commerce Landing Page</title>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: "Poppins", sans-serif;
    }

    body {
      height: 100vh;
      background: linear-gradient(135deg, #6a11cb, #2575fc);
      background-size: 300% 300%;
      animation: gradientMove 12s ease infinite;
      display: flex;
      justify-content: center;
      align-items: center;
    }

    @keyframes gradientMove {
      0% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
      100% { background-position: 0% 50%; }
    }

    .container {
      text-align: center;
      color: #fff;
      animation: fadeIn 2s ease;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    h1 {
      font-size: 3.2rem;
      margin-bottom: 1rem;
      text-shadow: 2px 2px 15px rgba(0, 0, 0, 0.5);
      animation: glow 3s ease-in-out infinite alternate;
    }

    @keyframes glow {
      from { text-shadow: 0 0 10px #ffffff; }
      to { text-shadow: 0 0 25px #ffee88; }
    }

    .btn-group {
      margin-top: 1.8rem;
      display: flex;
      gap: 25px;
      justify-content: center;
    }

    .btn {
      padding: 14px 35px;
      font-size: 1.2rem;
      border: none;
      border-radius: 35px;
      cursor: pointer;
      transition: 0.3s;
      letter-spacing: 1px;
    }

    .login {
      background: #ffdd57;
      color: #000;
      box-shadow: 0 0 10px rgba(255, 221, 87, 0.7);
    }

    .register {
      background: transparent;
      border: 2px solid #fff;
      color: #fff;
      box-shadow: 0 0 10px rgba(255, 255, 255, 0.6);
    }

    .btn:hover {
      transform: scale(1.15);
      box-shadow: 0 0 20px rgba(255, 255, 255, 0.9);
    }
  </style>
</head>
<body>
<%  response.setHeader("Cache-Control", "no-cache,no-store,must-revalidate"); //HTTP 1.1 works for our project on jsp pages
//response.setHeader("Pragma", "no-cache");//HTTP1.0
//response.setHeader("Expires", "0");//Proxises
	%>
  <div class="container">
    <h1>Welcome to Our Deshmukh E-commerce Store</h1>
    <div class="btn-group">
      <a href="Demo_Login_Page.jsp" class="btn login">Login</a>
      <a href="Demo_Registration_Page.jsp" class="btn register">Register</a>
    </div>
  </div>
</body>
</html>
