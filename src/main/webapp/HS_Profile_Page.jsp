<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Profile Page</title>
</head>
<body>
<%

String userName = (String) session.getAttribute("my_key");

%>

<h1>Welcome to Researcher Profile Page, <%= userName %>!</h1>


<a href="HS_Home_Page.jsp">Home Page </a> &nbsp; &nbsp;
<a href="HS_About_US.jsp">About Us </a> &nbsp; &nbsp;

</body>
</html>