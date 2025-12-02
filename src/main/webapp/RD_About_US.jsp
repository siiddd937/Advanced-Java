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

String userName = (String) request.getAttribute("name_key");

%>

<h1>Welcome to Researcher About US Page, <%= userName %>!</h1>

<a href="RD_Profile_Page.jsp">Profile Page </a> &nbsp; &nbsp;
<a href="RD_Home_Page.jsp">Home Page </a> &nbsp; &nbsp;

</body>
</html>