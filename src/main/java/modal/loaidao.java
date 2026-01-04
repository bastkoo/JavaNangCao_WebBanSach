package modal;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class loaidao {
	public ArrayList<Loai> getLoai() throws Exception{
		ArrayList<Loai> ds = new ArrayList<>();
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		String sql = "select * from loai";
		PreparedStatement pstm = kn.cn.prepareStatement(sql);
		ResultSet rs = pstm.executeQuery();
		while (rs.next()) {
			String maloai = rs.getString("maloai");
			String tenloai = rs.getString("tenloai");
			ds.add(new Loai(maloai,tenloai));
		}
		rs.close(); pstm.close(); kn.cn.close();
		return ds;
	}
	
	// Hàm thêm
    public int them(String ml, String tl) throws Exception {
        KetNoi kn = new KetNoi();
        kn.ketnoi();
        String sql = "INSERT INTO Loai(maloai, tenloai) VALUES(?, ?)";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setString(1, ml);
        cmd.setString(2, tl);
        int kq = cmd.executeUpdate();
        kn.cn.close();
        return kq;
    }

    // Hàm sửa
    public int sua(String ml, String tl) throws Exception {
        KetNoi kn = new KetNoi();
        kn.ketnoi();
        String sql = "UPDATE Loai SET tenloai = ? WHERE maloai = ?";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setString(1, tl);
        cmd.setString(2, ml); // set maloai cho dau hoi thu 2
        int kq = cmd.executeUpdate();
        kn.cn.close();
        return kq;
    }

    // Hàm xóa
    public int xoa(String ml) throws Exception {
        KetNoi kn = new KetNoi();
        kn.ketnoi();
        String sql = "DELETE FROM Loai WHERE maloai = ?";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setString(1, ml);
        int kq = cmd.executeUpdate();
        kn.cn.close();
        return kq;
    }
}
