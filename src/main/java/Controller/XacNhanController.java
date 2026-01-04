package Controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import modal.KhachHang;
import modal.XacNhanBO;
import modal.khachhangbo;

/**
 * Servlet implementation class XacNhanController
 */
@WebServlet("/XacNhanController")
public class XacNhanController extends HttpServlet {
	@Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            XacNhanBO bo = new XacNhanBO();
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


            String btnxn = request.getParameter("btnxn");
            if (btnxn!=null) {
            	long maHD = Long.parseLong(request.getParameter("maHD"));
                String maSach = request.getParameter("maSach");
                String emailKhachHang = request.getParameter("email");
            	bo.xacNhan(maHD);
            	if(emailKhachHang != null && !emailKhachHang.isEmpty()) {
                    try {
                        String tieuDe = "Xác nhận đơn hàng #" + maHD;
                        String noiDung = "<p>Xin chào,</p>"
                                       + "<p>Đơn hàng số <b>" + maHD + "</b> của bạn đã được Admin xác nhận thành công.</p>"
                                       + "<p>Sách sẽ sớm được chuyển đến bạn.</p>"
                                       + "<p>Cảm ơn bạn đã mua hàng!</p>";

                        JavaMailUtil.sendMail(emailKhachHang, tieuDe, noiDung);
                        System.out.println("Da gui mail thanh cong den: " + emailKhachHang);
                    } catch (Exception e) {
                        e.printStackTrace();
                        System.out.println("Gui mail that bai!");
                        // Có thể set thông báo lỗi vào request nếu muốn hiển thị lên JSP
                    }
                }
            }
            request.setAttribute("dsXacNhan", bo.getDanhSachChuaThanhToan());
            request.getRequestDispatcher("xacnhan.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }

    }

    @Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {


        doGet(request, response);
    }
}