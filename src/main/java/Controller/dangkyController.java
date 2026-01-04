package Controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import modal.khachhangbo;

/**
 * Servlet implementation class dangkyController
 */
@WebServlet("/dangkyController")
public class dangkyController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public dangkyController() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("utf-8");
		response.setCharacterEncoding("utf-8");
		String ht = request.getParameter("fullname");
		String dc = request.getParameter("dc");
		String sdt = request.getParameter("sdt");
		String email = request.getParameter("email");
		String tk = request.getParameter("tk");
		String mk = request.getParameter("mk");
		String btn = request.getParameter("btndk");
		khachhangbo khbo = new khachhangbo();
		int x = 0;
		if (btn != null) {
			if (ht != null && mk != null && dc != null && sdt != null && email != null && tk != null) {
				ht = ht.trim();
				dc = dc.trim();
				sdt = sdt.trim();
				email = email.trim();
				tk = tk.trim();
				try {
					x = khbo.themKhachHang(ht, dc, sdt, email, tk, mk);
				} catch (Exception e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
			}
			response.sendRedirect("dangnhapController");
			return;
		}
		if (x > 0) {
			System.out.print("Đã thêm thành công");
		}
		request.getRequestDispatcher("dangky.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
