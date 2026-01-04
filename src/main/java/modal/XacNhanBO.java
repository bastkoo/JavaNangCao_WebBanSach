package modal;

import java.util.ArrayList;

public class XacNhanBO {
	XacNhanDAO xacnhanDAO = new XacNhanDAO();
	public boolean xacNhan(long maHD) throws Exception {
	    return xacnhanDAO.xacNhanDon(maHD);
	}
	public ArrayList<XacNhanDTO> getDanhSachChuaThanhToan() throws Exception {
	    return xacnhanDAO.getDanhSachChuaThanhToan();
	}
}
