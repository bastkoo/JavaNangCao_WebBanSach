package Controller;

import java.io.File;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileUploadException;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

import modal.sachbo;

/**
 * Servlet implementation class sachAdminController
 */
@WebServlet("/sachAdminController")
public class sachAdminController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public sachAdminController() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setCharacterEncoding("UTF-8");
		if (request.getContentLength() <= 0) {// Chay lan dau chua co du lieu
			RequestDispatcher rd = request.getRequestDispatcher("sachadmin.jsp");
			rd.forward(request, response);
		} else {
			DiskFileItemFactory factory = new DiskFileItemFactory();
			DiskFileItemFactory fileItemFactory = new DiskFileItemFactory();
			ServletFileUpload upload = new ServletFileUpload(fileItemFactory);
			String dirUrl1 = request.getServletContext().getRealPath("") + File.separator + "images";
			response.getWriter().println(dirUrl1);
			String masach = "", tensach = "", tacgia = "", maloai = "", anh = "";
			java.sql.Date ngaynhap = null;
            long gia = 0, soluong = 0;
            int sotap = 0;
			try {

				List<FileItem> fileItems = upload.parseRequest(request);// Lấy về các đối tượng gửi lên
				// duyệt qua các đối tượng gửi lên từ client gồm file và các control
				for (FileItem fileItem : fileItems) {
					if (!fileItem.isFormField()) {// Nếu ko phải các control=>upfile lên
						// xử lý file
						String nameimg = fileItem.getName();
						if (!nameimg.equals("")) {
							// Lấy đường dẫn hiện tại, chủ ý xử lý trên dirUrl để có đường dẫn đúng
							String dirUrl = request.getServletContext().getRealPath("") + File.separator + "images";
							File dir = new File(dirUrl);
							if (!dir.exists()) {// nếu ko có thư mục thì tạo ra
								dir.mkdir();
							}
							String fileImg = dirUrl + File.separator + nameimg;
							File file = new File(fileImg);// tạo file
	
							try {
								fileItem.write(file);// lưu file
								System.out.println("UPLOAD THÀNH CÔNG...!");
								System.out.println("Đường dẫn lưu file là: " + dirUrl);
								System.out.print(fileImg);
							} catch (Exception e) {
								e.printStackTrace();
							}
							anh = "images/" + nameimg;
						}
					} else// Neu la control
					{
						String fieldName = fileItem.getFieldName();
						String fieldValue = fileItem.getString("UTF-8");
						if (fieldName.equals("txtmasach")) masach = fieldValue;
                        if (fieldName.equals("txttensach")) tensach = fieldValue;
                        if (fieldName.equals("txttacgia")) tacgia = fieldValue;
                        if (fieldName.equals("txtmaloai")) maloai = fieldValue;
                        if (fieldName.equals("txtsoluong")) soluong = Long.parseLong(fieldValue);
                        if (fieldName.equals("txtgia")) gia = Long.parseLong(fieldValue);
                        if (fieldName.equals("txtsotap")) sotap = Integer.parseInt(fieldValue);
                        if (fieldName.equals("txtngaynhap") && !fieldValue.isEmpty()) {
                            // fieldValue có dạng "2023-10-25"
                            ngaynhap = java.sql.Date.valueOf(fieldValue); 
                        }
						if (fieldName.equals("btnxoa")) {
							String dirUrl = request.getServletContext().getRealPath("") + File.separator + "images";
							;
							File f1 = new File(dirUrl + "//baithi.png");
							f1.delete();
							System.out.print("đã xóa");
						}
					}
					
				}
				sachbo sbo = new sachbo();
				sbo.themSach(masach, tensach, tacgia, soluong, gia, anh, maloai, sotap, ngaynhap);
				response.sendRedirect("quanlySachController");
			} catch (Exception e) {
				e.printStackTrace();
			}
		}
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
