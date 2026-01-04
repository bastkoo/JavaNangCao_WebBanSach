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

import modal.GioHang;
import modal.Loai;
import modal.giohangbo;
import modal.loaibo;

/**
 * Servlet implementation class GioHangController
 */
@WebServlet("/GioHangController")
public class GioHangController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public GioHangController() {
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

		HttpSession session = request.getSession();
//		if (session.getAttribute("makh")==null) {
//			response.sendRedirect("dangnhapController");
//			return;
//		}
		String ms = request.getParameter("ms");
		String tralaiall = request.getParameter("tralaiall");
		String tieptuc = request.getParameter("tieptuc");
		RequestDispatcher rd = request.getRequestDispatcher("GioHang.jsp");
		giohangbo G = (giohangbo) session.getAttribute("gh");
		giohangbo ghbo = new giohangbo();
		if (G==null) {
			session.setAttribute("gh", new giohangbo());
		}
		if (tralaiall != null) {
			G.XoaAll();
			session.setAttribute("gh", G);
		}
		if (tieptuc != null) {
			request.getRequestDispatcher("tcController").forward(request, response);
		}

		try {
			loaibo lbo = new loaibo();
			ArrayList<Loai> ds1 = lbo.getLoai();
			request.setAttribute("ds", ds1);
			ArrayList<GioHang> gh = G.getGh();
			request.setAttribute("gh", gh);

		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		if (G != null) {
			Long tt = G.tongTien();
			request.setAttribute("tt", tt);
		}
		if (G == null || G.getGh().isEmpty()) {
			response.sendRedirect("tcController");
			return;
		}
		rd.forward(request, response);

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
