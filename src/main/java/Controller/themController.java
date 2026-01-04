package Controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import modal.giohangbo;

/**
 * Servlet implementation class themController
 */
@WebServlet("/themController")
public class themController extends HttpServlet {
	private static final long serialVersionUID = 1L;

    /**
     * @see HttpServlet#HttpServlet()
     */
    public themController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		HttpSession session = request.getSession();
		String ms = request.getParameter("ms");
		String ts = request.getParameter("ts");
		String gia = request.getParameter("gia");
		giohangbo G = (giohangbo)session.getAttribute("gh");
		if (ts!=null&&ms!=null&&gia!=null&&!gia.trim().isEmpty()){
			if (G==null){
				G= new giohangbo();
				session.setAttribute("gh", G);
			}
			try{
			long giaSach = Long.parseLong(gia);
			G.Them(ms, ts, giaSach);
			session.setAttribute("gh", G);
			} catch (NumberFormatException e){}
		}
		response.sendRedirect("GioHangController");
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
