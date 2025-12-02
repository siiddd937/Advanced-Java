<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<form action="HS_Login" method="post">
  

  <div>
    <label for="email">Email: </label>
    <input
      type="email"
      name="user_email"
      placeholder="Enter your email address"
      required
    />
  </div>
   
   <div>
    <label for="password">Password: </label>
    <input
    	type="password"
      name="user_password"
      placeholder="Enter your password"
      required
    >
  </div>

  <div>
    <input type="submit" value="Login">
  </div>
</form>

</body>
</html>