package Controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import modal.KhachHang;
import modal.ThongKeBO;
import modal.khachhangbo;

/**
 * Servlet implementation class ThongKeController
 */
@WebServlet("/ThongKeController")
public class ThongKeController extends HttpServlet {
    @Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            ThongKeBO tkbo = new ThongKeBO();
            khachhangbo khbo = new khachhangbo();
            HttpSession session= request.getSession();
            if (session.getAttribute("un")==null) {
            	response.sendRedirect("dangnhapController");
            	return;
            }
            KhachHang x = (KhachHang) session.getAttribute("un");
            String tk = x.getTendn();
            if (!khbo.quyen(tk)) {
            	response.sendRedirect("tcController");
            	return;
            }
            // Lấy dữ liệu
            int tongSach = tkbo.tongSoSach();
            int tongLoai = tkbo.tongSoLoai();
            request.setAttribute("tongSach", tongSach);
            request.setAttribute("tongLoai", tongLoai);
            request.setAttribute("dsLoai", tkbo.soSachTheoLoai());

            // Chuyển qua JSP
            RequestDispatcher rd = request.getRequestDispatcher("thongke.jsp");
            rd.forward(request, response);
        }
        catch (Exception e) {
            e.printStackTrace();
        }
    }
}