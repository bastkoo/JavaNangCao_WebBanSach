package modal;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class LichSudao {
	public ArrayList<LichSu> getLichSu(long makh) throws Exception{
		ArrayList<LichSu> ds = new ArrayList<>();
		KetNoi kn = new KetNoi();
		long ma = 0;
		kn.ketnoi();
		Connection conn = kn.cn;
		String sql = "select tensach, SoLuongMua, anh, SoLuongMua*gia as 'thanhtien', damuact, MaHoaDon\r\n"
				+ "from vls\r\n"
				+ "where makh = ?\r\n"
				+ "order by NgayMua desc, MaHoaDon desc";
		PreparedStatement pstm = conn.prepareStatement(sql);
		pstm.setLong(1, makh);
		ResultSet rs = pstm.executeQuery();
		while (rs.next()) {
			String tenSach = rs.getString("tensach");
			Long soLuongMua = rs.getLong("SoLuongMua");
			String anh = rs.getString("anh");
			long thanhTien = rs.getLong("thanhtien");
			boolean damua = rs.getBoolean("damuact");
			long maHD = rs.getLong("MaHoaDon");
			LichSu x = new LichSu(tenSach, soLuongMua, anh, thanhTien, damua, maHD);
			ds.add(x);
		}
		rs.close(); pstm.close(); conn.close();
		return ds;
	}
}
