package modal;

import java.util.ArrayList;

public class XacNhanChiTietBO {
	XacNhanChiTietDAO ctDAO = new XacNhanChiTietDAO();
	public ArrayList<XacNhanChiTiet> listChiTiet(int maHoaDon) throws Exception{
		return ctDAO.listChiTiet(maHoaDon);
	}
	public void xacNhanCT(int maChiTiet) throws Exception {
		ctDAO.xacNhanCT(maChiTiet);
	}
}
