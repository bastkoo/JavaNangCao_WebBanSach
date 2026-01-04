package Controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import modal.HoaDonHomNay;
import modal.KhachHang;
import modal.Sach;
import modal.ThongKe;
import modal.TrangChuBO;
import modal.khachhangbo;

@WebServlet("/tcAdminController")
public class tcAdminController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
			HttpSession session= request.getSession();
            khachhangbo khbo = new khachhangbo();
            if (session.getAttribute("un")==null) {
            	response.sendRedirect("dangnhapController");
            	return;
            }
            KhachHang x = (KhachHang) session.getAttribute("un");
            String tkhoan = x.getTendn();
            if (!khbo.quyen(tkhoan)) {
            	response.sendRedirect("tcController");
            	return;
            }
			
			TrangChuBO bo = new TrangChuBO();
			//Xóa hóa đơn quá hạn
			bo.xoaHoaDon();
			// 1. Lấy dữ liệu Hóa đơn hôm nay & Tính tổng
			ArrayList<HoaDonHomNay> listHD = bo.getHoaDonHomNay();
			long tongThuNhap = bo.tinhTongThuNhapHomNay(listHD);
			
			// 2. Lấy danh sách sách sắp hết
			ArrayList<Sach> listSach = bo.getSachSapHet();

			// 3. Lấy dữ liệu biểu đồ và chuyển thành chuỗi JSON đơn giản để JS đọc
			ArrayList<ThongKe> listTk = bo.getDoanhThu3Thang();
			String chartLabels = "";
			String chartData = "";
			
			for (ThongKe tk : listTk) {
				chartLabels += "'Tháng " + tk.getThang() + "',";
				chartData += tk.getTongDoanhThu() + ",";
			}
			// Xóa dấu phẩy cuối cùng nếu chuỗi không rỗng
			if (!chartLabels.isEmpty()) {
				chartLabels = chartLabels.substring(0, chartLabels.length() - 1);
				chartData = chartData.substring(0, chartData.length() - 1);
			}

			// Gửi dữ liệu sang JSP
			request.setAttribute("dsHoaDonHomNay", listHD);
			request.setAttribute("tongThuNhap", tongThuNhap);
			request.setAttribute("dsSachSapHet", listSach);
			request.setAttribute("chartLabels", chartLabels);
			request.setAttribute("chartData", chartData);

			RequestDispatcher rd = request.getRequestDispatcher("trangchuAdmin.jsp");
			rd.forward(request, response);

		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}
}