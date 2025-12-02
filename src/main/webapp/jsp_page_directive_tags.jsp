<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
 <%@page import="java.util.Scanner" %>
 <%@page import="java.lang.*" %>
 <%@page import="java.sql.*" %>
 <%@page isErrorPage="true" %>
 
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Directive Tags</title>
</head>
<body>

<% pageContext.setAttribute("x", 10);  %> 
<%=// exception.getStackTrace() 
pageContext.getAttribute("x")%>


<% 
	//Scriptlet TAgs to demonstrate JSP Directive Tags
	//JSP Directive Tags are upside imported already in page tag & following is some examples of using those packages
	
	// Example usage of imported classes
	Scanner scanner = new Scanner(System.in);
	out.println("Scanner class imported successfully!<br>");
	
	scanner.close();

	String sampleString = "Hello, JSP!";
	out.println("String class imported successfully! Sample String: " + sampleString + "<br>");

	// Example database connection (Note: This is just for demonstration; actual DB connection requires proper setup)
	try {
		Class.forName("org.postgresql.Driver");
		Connection conn = DriverManager.getConnection("jdbc:postgresql://localhost:5432/MyInfo?user=postgres&password=root");
		out.println("SQL classes imported successfully! Database connection established.<br>");
		conn.close();
	} catch (Exception e) {
		out.println("Database connection failed: " + e.getMessage() + "<br>");
	}
	%>


	




</body>
</html>