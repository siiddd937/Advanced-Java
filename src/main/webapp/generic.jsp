<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Generic_Servlet</title>
</head>
<body>

<h2>Read The Data : </h2>

<form action="generic_read">
  <div>
    <label for="name">Name: </label>
    <input
      type="text"
      name="user_name"
      placeholder="Enter your full name"
      required
    />
  </div>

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
    <label for="address">Address: </label>
    <textarea
      name="user_address"
      placeholder="Enter your street address, city, and zip code"
      rows="4"
      required
    ></textarea>
  </div>

  <div>
    <button type="submit" value="submit">Submit</button>
  </div>
</form>


</body>
</html>