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

import modal.KhachHang;
import modal.Loai;
import modal.khachhangbo;
import modal.loaibo;

/**
 * Servlet implementation class LoaiController
 */
@WebServlet("/LoaiController")
public class LoaiController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public LoaiController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Xử lý tiếng Việt
        request.setCharacterEncoding("utf-8");
        response.setCharacterEncoding("utf-8");
        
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
            
            // Lấy dữ liệu từ form hoặc url
            String ml = request.getParameter("txtmaloai");
            String tl = request.getParameter("txttenloai");
            
            // Xử lý các nút bấm (Add, Update)
            if(request.getParameter("btnAdd") != null) {
                lbo.them(ml, tl);
            } else if (request.getParameter("btnUpdate") != null) {
                lbo.sua(ml, tl);
            } else {
                // Xử lý nút xóa (truyền qua URL)
                String mlXoa = request.getParameter("mlXoa");
                if(mlXoa != null) {
                    lbo.xoa(mlXoa);
                }
            }
            
            // Lấy danh sách mới nhất về
            ArrayList<Loai> ds = lbo.getLoai();
            request.setAttribute("dsloai", ds);
            
            // Chuyển tiếp về trang JSP
            RequestDispatcher rd = request.getRequestDispatcher("qlLoai.jsp");
            rd.forward(request, response);
            
        } catch (Exception e) {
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
