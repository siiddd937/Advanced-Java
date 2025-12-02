<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title> Home Page</title>
</head>
<body>

<%

String userName = (String) session.getAttribute("my_key");

%>

<h1>Welcome to Researcher Home Page, <%= userName %>!</h1>

<a href="HS_Profile_Page.jsp">Profile Page </a> &nbsp; &nbsp;
<a href="HS_About_US.jsp">About Us </a> &nbsp; &nbsp;
<a href="Http_Session_Logout">Logout </a> &nbsp; &nbsp;

</body>
</html>