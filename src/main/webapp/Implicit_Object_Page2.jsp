<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Implicit Object PAge 2</title>
</head>
<body>

<%
	String name=request.getParameter("userinput");
%>
<%= "Welcome Mam ! "+name %>

</body>
</html>