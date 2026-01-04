package modal;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class giohangdao {
	public int hoaDon(long makh) throws Exception {
		int result = 0;
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		Connection conn = kn.cn;
		String sql = "insert into hoadon(makh, NgayMua, damua)\r\n"
				+ "values (?,GETDATE(),0)";
		PreparedStatement pstm = conn.prepareStatement(sql);
		pstm.setLong(1, makh);
		result = pstm.executeUpdate();
		pstm.close(); conn.close();
		return result;
	}
	public long getMaHD(long makh) throws Exception {
		KetNoi kn = new KetNoi();
		long ma = 0;
		kn.ketnoi();
		Connection conn = kn.cn;
		String sql = "select max(MaHoaDon) as 'MaHoaDon'\r\n"
				+ "from hoadon\r\n"
				+ "where makh = ?\r\n";
		PreparedStatement pstm = conn.prepareStatement(sql);
		pstm.setLong(1, makh);
		ResultSet rs = pstm.executeQuery();
		while (rs.next()) {
			ma = rs.getLong("MaHoaDon");
		}
		pstm.close(); conn.close();
		return ma;
	}
	public long themChiTietHD (String maSach, long soLuong, long maHD) throws Exception {
		int result = 0;
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		Connection conn = kn.cn;
		String sql = "insert into ChiTietHoaDon (MaSach, SoLuongMua, MaHoaDon, damua)\r\n"
				+ "values (?, ? ,?, 0)";
		PreparedStatement pstm = conn.prepareStatement(sql);
		pstm.setString(1, maSach);
		pstm.setLong(2, soLuong);
		pstm.setLong(3, maHD);
		result = pstm.executeUpdate();
		pstm.close(); conn.close();
		return result;
	}
}
