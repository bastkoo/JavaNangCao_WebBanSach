<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<%
	String un = request.getParameter("txtun");
	String pass = request.getParameter("txtpass");
	if (un != null && pass != null) {
		if (un.equals("abc") && pass.equals("123")) {
			session.setAttribute("un", un);
			response.sendRedirect("menu.jsp");
		} else
			response.sendRedirect("dangnhap.jsp?tb=1");
	}
	%>
</body>
</html>