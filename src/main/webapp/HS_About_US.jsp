<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>About US Page</title>
</head>
<body>
<%

String userName = (String) session.getAttribute("my_key");

%>

<h1>Welcome to Researcher About US Page, <%= userName %>!</h1>

<a href="HS_Profile_Page.jsp">Profile Page </a> &nbsp; &nbsp;
<a href="HS_Home_Page.jsp">Home Page </a> &nbsp; &nbsp;


</body>
</html>