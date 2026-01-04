<%@page import="modal.GioHang"%>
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
<% String ms = request.getParameter("ms");
			String ts = request.getParameter("ts");
			String gia = request.getParameter("gia");	
			giohangbo G = (giohangbo)session.getAttribute("gh");
			if (ts!=null&&ms!=null&&gia!=null&&!gia.trim().isEmpty()){			
				if (G==null){
					G= new giohangbo();
				}
				try{
				long giaSach = Long.parseLong(gia);
				G.Them(ms, ts, giaSach);
				session.setAttribute("gh", G);
				} catch (NumberFormatException e){};
			}
	response.sendRedirect("GioHang.jsp");
%>
</body>
</html>