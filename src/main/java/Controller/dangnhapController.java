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
import modal.khachhangbo;
import nl.captcha.Captcha;

/**
 * Servlet implementation class dangnhapController
 */
@WebServlet("/dangnhapController")
public class dangnhapController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public dangnhapController() {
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
		if (session.getAttribute("slDN") == null) {
			session.setAttribute("slDN", 0);
		}
		try {
			String un = request.getParameter("txtun");
			String pass = request.getParameter("txtpass");
			RequestDispatcher rds = request.getRequestDispatcher("dangnhap.jsp");
			RequestDispatcher rdd = request.getRequestDispatcher("tcController");
			Captcha captcha = (Captcha) session.getAttribute(Captcha.NAME);
			request.setCharacterEncoding("UTF-8");

			int sl = (int) session.getAttribute("slDN");
			if (sl > 3) {

			    // Luôn lấy answer
			    String answer = request.getParameter("answer");

			    // Nếu lần đầu hoặc reload trang login -> tạo Captcha mới
			    if (answer == null) {
			        response.sendRedirect("dangnhapController");
			        return;
			    }

			    // Nếu captcha sai
			    if (!captcha.isCorrect(answer)) {
			        request.setAttribute("err", "Captcha sai");

			        // Tạo captcha mới
			        Captcha newCap = new Captcha.Builder(150, 50)
			                .addText()
			                .gimp()
			                .addNoise()
			                .addBorder()
			                .build();
			        session.setAttribute(Captcha.NAME, newCap);

			        rds.forward(request, response);
			        return;
			    }

			    // -------- CAPTCHA ĐÚNG → kiểm tra tài khoản --------
			    if (un != null && pass != null) {
			        khachhangbo khbo = new khachhangbo();
			        KhachHang kh = khbo.ktDangNhap(un, pass);

			        if (kh != null) {
			            session.setAttribute("makh", kh.getMakh());
			            session.setAttribute("un", kh);
			            rdd.forward(request, response);
			            return;
			        } else {
			            request.setAttribute("err", "Đăng nhập sai");

			            int x = (int) session.getAttribute("slDN");
			            session.setAttribute("slDN", x + 1);

			            // Tạo captcha mới
			            Captcha newCap = new Captcha.Builder(150, 50)
			                    .addText()
			                    .gimp()
			                    .addNoise()
			                    .addBorder()
			                    .build();
			            session.setAttribute(Captcha.NAME, newCap);

			            rds.forward(request, response);
			            return;
			        }
			    }

			    // Nếu không nhập user/pass → quay lại login
			    rds.forward(request, response);
			    return;
			}


				if (un != null && pass != null) {
					khachhangbo khbo = new khachhangbo();
					KhachHang kh = khbo.ktDangNhap(un, pass);
					if (kh != null) { // Dang nhap dung
						session.setAttribute("makh", kh.getMakh());
						session.setAttribute("un", kh);
						if (!khbo.quyen(un)) {
							rdd.forward(request, response);
							return;
						}
						else {
							response.sendRedirect("quanlySachController");
							return;
						}

					} else {
						request.setAttribute("err", "Dang nhap sai");
						int x = (int) session.getAttribute("slDN");
						x = x + 1;
						session.setAttribute("slDN", x);
						rds.forward(request, response);
						return;
					}
				} else {// Chay lan dau
					rds.forward(request, response);
				}

		} catch (Exception e) {
			e.printStackTrace();
		}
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
