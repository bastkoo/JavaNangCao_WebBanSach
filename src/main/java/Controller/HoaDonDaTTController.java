package Controller;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import modal.HoaDonDaTT;
import modal.HoaDonDaTTBO;

// Định nghĩa đường dẫn URL để truy cập
@WebServlet("/HoaDonDaTTController")
public class HoaDonDaTTController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// Xử lý encoding tiếng Việt
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		
		try {
			// 1. Gọi BO để lấy dữ liệu
			HoaDonDaTTBO bo = new HoaDonDaTTBO();
			ArrayList<HoaDonDaTT> danhSach = bo.listHDDTT();
			
			// 2. Đặt dữ liệu vào request attribute để truyền sang JSP
			// "dsHoaDon" là tên biến sẽ dùng trong JSP
			request.setAttribute("dsHoaDon", danhSach);
			
			// 3. Chuyển tiếp (Forward) sang trang JSP hiển thị
			RequestDispatcher rd = request.getRequestDispatcher("hoadondatt.jsp");
			rd.forward(request, response);
			
		} catch (Exception e) {
			e.printStackTrace();
			// Có thể chuyển hướng sang trang lỗi nếu cần
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}
}