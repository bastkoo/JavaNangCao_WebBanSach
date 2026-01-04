package Controller;

import java.io.File;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import modal.sachbo;

/**
 * Servlet implementation class XoaSachController
 */
@WebServlet("/XoaSachController")
public class XoaSachController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public XoaSachController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String masach = request.getParameter("ms");
        String pathAnh = request.getParameter("anh"); // Ví dụ: "images/book1.jpg"

        // BƯỚC 1: Xóa file ảnh vật lý trên server
        if (pathAnh != null && !pathAnh.isEmpty()) {
            // Lấy đường dẫn tuyệt đối đến thư mục chứa ảnh
            String folderRoot = request.getServletContext().getRealPath("");
            String absolutePath = folderRoot + File.separator + pathAnh;
            
            File file = new File(absolutePath);
            if (file.exists()) {
                file.delete(); // Xóa file khỏi thư mục images
                System.out.println("Đã xóa file ảnh: " + absolutePath);
            }
        }

        // BƯỚC 2: Xóa dữ liệu trong CSDL
        try {
            sachbo sbo = new sachbo();
            sbo.XoaSach(masach); 
        } catch (Exception e) {
            e.printStackTrace();
        }

        // BƯỚC 3: Quay lại trang quản lý
        response.sendRedirect("quanlySachController");
    }


	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
