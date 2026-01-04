package modal;

import java.util.ArrayList;

public class HoaDonDaTTBO {
	HoaDonDaTTDAO hdDAO = new HoaDonDaTTDAO();
	public ArrayList<HoaDonDaTT> listHDDTT() throws Exception{
		return hdDAO.listHDDTT();
	}
}