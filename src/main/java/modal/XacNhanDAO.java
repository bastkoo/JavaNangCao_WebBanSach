package modal;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class XacNhanDAO {
	public boolean xacNhanDon(long maHD) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
	    String sql = "UPDATE hoadon\r\n"
	    		+ "SET damua = 1\r\n"
	    		+ "WHERE MaHoaDon = ?";
	    PreparedStatement cmd = kn.cn.prepareStatement(sql);
	    cmd.setLong(1, maHD);
	    boolean x =  cmd.executeUpdate() > 0;
	    cmd.close(); kn.cn.close();
	    return x;
	}
	public ArrayList<XacNhanDTO> getDanhSachChuaThanhToan() throws Exception {
	    ArrayList<XacNhanDTO> ds = new ArrayList<>();
	    KetNoi kn = new KetNoi();
	    kn.ketnoi();

	    String sql =
	        "SELECT * FROM View_xacnhan";

	    PreparedStatement cmd = kn.cn.prepareStatement(sql);
	    ResultSet rs = cmd.executeQuery();

	    while (rs.next()) {
	        XacNhanDTO x = new XacNhanDTO();
	        x.setMaHoaDon(rs.getLong("MaHoaDon"));
	        x.setMakh(rs.getLong("makh"));
	        x.setHoTen(rs.getString("hoten"));
	        x.setSoLuong(rs.getInt("tongsoluong"));
	        x.setThanhTien(rs.getLong("thanhtien"));
	        x.setEmail(rs.getString("email"));
	        ds.add(x);
	    }

	    rs.close();
	    cmd.close();
	    kn.cn.close();

	    return ds;
	}
}
