<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Implicit Object PAge 1</title>
</head>
<body>


<%
	String name="Siddhesh Deshmukh";
	// To print output on the webpage using out implicit object
	out.println("Welcome to JSP Programming! " + name);
%>

<%
	request.setAttribute("username", "Minya Deshmukh");
	//To get the value of attribute set in request scope
	String user = (String) request.getAttribute("username");
%>

 <h4> Got the name of attribute from request scope </h4> ${requestScope.username}

<%
	session.setAttribute("username2", "Minya Deshmukh");
	//To get the value of attribute set in request scope
	String user2 = (String) session.getAttribute("username2");
%>

 <h4> Got the name of attribute from session scope </h4> ${sessionScope.username2}


	<form action="Implicit_Object_Page2.jsp" method="post">
		
		<label> Enter Name :
			<input type="text" name="userinput" placeholder="Enter something" required>
		</label>
			<br><br>
		<label>
			<input type="submit" value="Click me">
		</label>
		
		
		</form>
</body>
</html>