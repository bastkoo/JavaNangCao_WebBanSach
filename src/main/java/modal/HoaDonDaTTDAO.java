package modal;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class HoaDonDaTTDAO {
	public ArrayList<HoaDonDaTT> listHDDTT() throws Exception{
		ArrayList<HoaDonDaTT> ds = new ArrayList<HoaDonDaTT>();
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		String sql = "SELECT * FROM View_hoadon\r\n"
				+ "WHERE damua=1";
		PreparedStatement pstm = kn.cn.prepareStatement(sql);
		ResultSet rs = pstm.executeQuery();
		while (rs.next()) {
			int makh = rs.getInt("makh");
			String hoten = rs.getString("hoten");
			int MaHoaDon = rs.getInt("MaHoaDon");
			Date ngayMua = rs.getDate("NgayMua");
			boolean damua = rs.getBoolean("damua");
			HoaDonDaTT x = new HoaDonDaTT(makh,hoten,MaHoaDon,ngayMua,damua);
			ds.add(x);
		}
		rs.close(); pstm.close(); kn.cn.close();
		return ds;
	}
}
