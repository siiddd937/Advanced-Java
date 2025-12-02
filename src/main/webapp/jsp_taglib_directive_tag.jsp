<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="mytag" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Taglib Directive Tag </title>
</head>
<body>

<h1>Hi This is Taglib Directive Tag Example</h1>


<mytag :set var="siddhesh" value="2017"> </mytag :set>

<mytag :out value="${siddhesh}"></mytag :out>

	<mytag :choose>
	 <mytag :when test="${siddhesh == 2017}">
	    <h3>Yes Siddhesh is equal to 2017</h3>
	 </mytag :when> <mytag when test="${siddhesh > 2017}">
		        <h3>Siddhesh is greater than 2017</h3>
	 </mytag :when> 
	 <mytag :otherwise>
		<h3>Siddhesh is less than 2017</h3>
	</mytag "otherwise>
	
	</mytag>:choose>
	
	</body>
	
	</html>