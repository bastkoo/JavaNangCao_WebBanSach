package modal;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class XacNhanChiTietDAO {
	public ArrayList<XacNhanChiTiet> listChiTiet(int maHoaDon) throws Exception{
		ArrayList<XacNhanChiTiet> ds = new ArrayList<XacNhanChiTiet>();
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		String sql="select * from View_chitiethd\r\n"
				+ "where damua = 0 and MaHoaDon = ?";
		PreparedStatement pstm = kn.cn.prepareStatement(sql);
		pstm.setInt(1, maHoaDon);
		ResultSet rs = pstm.executeQuery();
		while (rs.next()) {
			String hoTen = rs.getString("hoten");
			String tenSach = rs.getString("tensach");
			int soLuongMua = rs.getInt("SoLuongMua");
			long gia = rs.getLong("gia");
			long thanhTien = rs.getLong("thanhtien");
			boolean daMua = rs.getBoolean("damua");
			int maChitiet = rs.getInt("MaChiTietHD");
			int maHD = rs.getInt("MaHoaDon");
			XacNhanChiTiet x = new XacNhanChiTiet(maHD, maChitiet, hoTen, tenSach, soLuongMua, gia, thanhTien, daMua);
			ds.add(x);
		}
		rs.close(); pstm.close(); kn.cn.close();
		return ds;
	}
	public void xacNhanCT(int maChiTiet) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		String sql = "UPDATE ChiTietHoaDon\r\n"
				+ "SET damua = 1\r\n"
				+ "WHERE MaChiTietHD = ?";
		PreparedStatement pstm = kn.cn.prepareStatement(sql);
		pstm.setInt(1, maChiTiet);
		int result = pstm.executeUpdate();
		if (result>0) System.out.print("Da xac nhan thanh cong chi tiet HD");
		pstm.close(); kn.cn.close();
	}
	
}
