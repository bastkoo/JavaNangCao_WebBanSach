package modal;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class thanhtoandao {
	public ArrayList<ThanhToan> dstt (long makh) throws Exception{
		ArrayList<ThanhToan> ds = new ArrayList<>();
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		Connection conn = kn.cn;
		String sql = "select * from vls\r\n"
				+ "WHERE makh=? and damuact = 0";
		PreparedStatement pstm = conn.prepareStatement(sql);
		pstm.setLong(1, makh);
		ResultSet rs = pstm.executeQuery();
		while (rs.next()) {
			String tenSach = rs.getString("tensach");
			String anh = rs.getString("anh");
			long slm = rs.getLong("SoLuongMua");
			boolean dm = rs.getBoolean("damuact");
			long tt = rs.getLong("tt");
			int ma = rs.getInt("MaHoaDon");
			ThanhToan x = new ThanhToan(tenSach, slm, anh, tt, dm,ma);
			ds.add(x);
		}
		rs.close(); pstm.close(); conn.close();
		return ds;
	}
}
