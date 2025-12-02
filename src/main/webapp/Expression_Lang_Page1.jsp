<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%  request.setAttribute("my_key", "5641");
	out.println("request scope my_key: " + request.getAttribute("my_key"));
%>
	<h3> My key is :  ${requestScope.my_key} </h3>
	
<% session.setAttribute("my_key2","9822");
    out.println("session scope my_key2: " + session.getAttribute("my_key2"));
%>
    <h3> My key2 is :  ${sessionScope.my_key2} </h3>
    
  <h3> Accessed Data from Expression Language Page 2 </h3>  <br>
   ${param.email} <br>
   ${param.age }

</body>
</html>