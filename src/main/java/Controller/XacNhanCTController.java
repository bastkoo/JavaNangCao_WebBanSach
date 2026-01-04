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
import modal.XacNhanChiTiet;
import modal.XacNhanChiTietBO;
import modal.khachhangbo;

/**
 * Servlet implementation class XacNhanCTController
 */
@WebServlet("/XacNhanCTController")
public class XacNhanCTController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public XacNhanCTController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		
		String maHD = request.getParameter("maHD");
		String btnxn = request.getParameter("btnxn");
		String maCTHD = request.getParameter("maCTHD");
		HttpSession session= request.getSession();
        khachhangbo khbo = new khachhangbo();
		try {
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
			
			XacNhanChiTietBO ctBO = new XacNhanChiTietBO();
			ArrayList<XacNhanChiTiet> dsXacNhan = new ArrayList<XacNhanChiTiet>();
			if (maHD!=null) dsXacNhan = ctBO.listChiTiet(Integer.parseInt(maHD));
			request.setAttribute("dsXacNhan", dsXacNhan);
			
			if (btnxn!=null) {
				ctBO.xacNhanCT(Integer.parseInt(maCTHD));
				response.sendRedirect("XacNhanCTController?maHD="+maHD);
				return;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		request.getRequestDispatcher("xacnhanchitiet.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
