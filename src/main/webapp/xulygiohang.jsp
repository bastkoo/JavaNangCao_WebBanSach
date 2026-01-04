<%@page import="modal.giohangbo"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
	<%String sl = request.getParameter("soluong");
	String btn1 = request.getParameter("capnhat");
	String btn2 = request.getParameter("tralai");
	String ms = request.getParameter("ms");
	String tralaiall = request.getParameter("tralaiall");
	String tieptuc = request.getParameter("tieptuc");
	if (btn2!=null){
		giohangbo g = (giohangbo)session.getAttribute("gh");
		if (g!=null) {
			g.Xoa(ms);
			session.setAttribute("gh", g);
			response.sendRedirect("GioHang.jsp");
		}
	}
	if (btn1!=null){
		giohangbo g = (giohangbo)session.getAttribute("gh");
		if (g!=null){
			g.Sua(ms, sl);
			session.setAttribute("gh", g);
			response.sendRedirect("GioHang.jsp");
		}
	}
	if (tralaiall!=null) {
		giohangbo g = (giohangbo)session.getAttribute("gh");
		g.XoaAll();
		session.setAttribute("gh", g);
		response.sendRedirect("GioHang.jsp");
	}
	if (tieptuc!=null){
		response.sendRedirect("tc.jsp");
	}
	%>
</body>
</html>