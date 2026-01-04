package Controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import modal.KhachHang;
import modal.Sach;
import modal.khachhangbo;
import modal.loaibo;
import modal.sachbo;

/**
 * Servlet implementation class tcAdminController
 */
@WebServlet("/quanlySachController")
public class quanlySachController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public quanlySachController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		try {
			HttpSession session= request.getSession();
            khachhangbo khbo = new khachhangbo();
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
			
			loaibo lbo = new loaibo();
			request.setCharacterEncoding("utf-8");
			response.setCharacterEncoding("utf-8");
			request.setAttribute("dsloai", lbo.getLoai());
			String trang = request.getParameter("page");
//			request.getRequestDispatcher("tc.jsp").forward(request, response);
			int page = 1;
			if (trang!=null) {
				page = Integer.parseInt(trang);
			}
			request.setAttribute("page", page);
			sachbo sbo = new sachbo();
			String ml = request.getParameter("ml");
			String key = request.getParameter("txttk");
			int soTrang = sbo.soLuongSach()/8;
			if (sbo.soLuongSach()%8!=0) {
				soTrang++;
			}


			ArrayList<Sach> ds = sbo.getSachPT(page);
			if (ml != null) {
				soTrang = sbo.soSachPL(ml)/8;
				if (sbo.soSachPL(ml)%8!=0) {
					soTrang++;
				}
				ds = sbo.getSachPL(page, ml); // neu chon ten loai
			}
			else if (key != null) {
				soTrang = sbo.SLtimTheoMa(key)/8;
				if (sbo.SLtimTheoMa(key)%8!=0) {
					soTrang++;
				}
				ds = sbo.timTheoMa(page, key);
			}
			System.out.print(soTrang);
			request.setAttribute("dssach", ds);
			request.setAttribute("key", key);
			request.setAttribute("ml", ml);
			request.setAttribute("soTrangTC", soTrang);
			request.getRequestDispatcher("quanlySach.jsp").forward(request, response);
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
