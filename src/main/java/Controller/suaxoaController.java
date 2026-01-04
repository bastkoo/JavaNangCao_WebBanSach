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
import modal.giohangbo;

/**
 * Servlet implementation class suaxoaController
 */
@WebServlet("/suaxoaController")
public class suaxoaController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public suaxoaController() {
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
		giohangbo g = (giohangbo) session.getAttribute("gh");
		if (g == null) {
			session.setAttribute("gh", new giohangbo());
		}
		String[] a = request.getParameterValues("cxoa");
		String msCapNhat = request.getParameter("capnhat");
		String msXoa = request.getParameter("tralai");
		String msXoaChon = request.getParameter("xoachon");
		String thanhtoan = request.getParameter("thanhtoan");

		RequestDispatcher rd = request.getRequestDispatcher("GioHangController");
		request.setAttribute("dsCheck", a);
		if (a != null && msXoaChon != null) {
			for (String i : a) {
				g.Xoa(i);
			}
		}
		if (msCapNhat != null) {
			String sl = request.getParameter(msCapNhat);
			g.Sua(msCapNhat, sl);
		}
		if (msXoa != null) {
			g.Xoa(msXoa);
		}
		giohangbo ghbo = new giohangbo();
		giohangbo G = (giohangbo) session.getAttribute("gh");
		if (thanhtoan != null) {
			if (a == null) {
				try {
					int x = ghbo.hoaDon((long) session.getAttribute("makh"));
					ArrayList<GioHang> gh = G.getGh();
					for (GioHang i : gh) {
						ghbo.themChiTietHD(i.getMaSach(), i.getSoLuong(),
								ghbo.getMaHD((long) session.getAttribute("makh")));
						System.out.print("Thêm chi tiết thành công");
					}
					G.XoaAll();
					session.setAttribute("gh", G);
				} catch (Exception e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
			}
			else {
				try {
					int x = ghbo.hoaDon((long) session.getAttribute("makh"));
					ArrayList<GioHang> gh = G.getGh();
					for (String j: a) {
						System.out.print(j+" ");
					}
					for (GioHang i : gh) {
						for (String j: a) {
							if (i.getMaSach().trim().toLowerCase().equals(j.trim().toLowerCase())) {
								ghbo.themChiTietHD(i.getMaSach(), i.getSoLuong(),
										ghbo.getMaHD((long) session.getAttribute("makh")));
								System.out.print("Thêm chi tiết thành công");
							}
						}
					}
				} catch (Exception e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
				for (String j: a) {
					G.Xoa(j);
					session.setAttribute("gh", G);
				}
			}
			System.out.print("Đã cập nhật thành công hóa đơn");
			response.sendRedirect("thanhtoanController");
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
