<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Scripting Tags</title>
</head>
<body>

<%!//Declaration Tag: Declare a class-level variable

int a=10;



int square(){     	
	return a*a;
	
}

String name="John Doe";

%>

<%//Scriptlet Tag: Write Java code to manipulate the variable and call the method into Method Level / servlet service()

out.print("Value of a: " + a + "<br>");
out.print("Square of a: " + square() + "<br>");

int b = 20;

%>


<%= "the value of a in expression tag is : "+a + "<br>"%>
<%= "the value of square() in expression tag is : "+square()+"<br>" %>
<%= "the name is : "+name+"<br>" %>
<%= "the value of a in expression tag is : "+b +"<br>"%>
<%= "addition of a with b is : " + (a+b) %>



</body>
</html>