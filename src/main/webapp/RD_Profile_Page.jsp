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

String userName = (String) request.getAttribute("name_key");

%>

<h1>Welcome to Researcher Profile Page, <%= userName %>!</h1>


<a href="RD_Home_Page.jsp">Home Page </a> &nbsp; &nbsp;
<a href="RD_About_US.jsp">About Us </a> &nbsp; &nbsp;

</body>
</html>