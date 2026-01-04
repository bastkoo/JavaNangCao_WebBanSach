package modal;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class ThongKeDAO {

    // Tổng số sách
    public int getTongSoSach() throws Exception {
    	KetNoi kn = new KetNoi();
    	kn.ketnoi();
    	int x = 0;
        String sql = "SELECT COUNT(*) FROM sach";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        ResultSet rs = cmd.executeQuery();
        if (rs.next()) {
			x= rs.getInt(1);
		}
        rs.close(); cmd.close(); kn.cn.close();
        return x;

    }

    // Tổng số loại
    public int getTongSoLoai() throws Exception {
    	KetNoi kn = new KetNoi();
    	kn.ketnoi();
    	int x = 0;
        String sql = "SELECT COUNT(*) FROM loai";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        ResultSet rs = cmd.executeQuery();
        if (rs.next()) {
			x= rs.getInt(1);
		}
        rs.close(); cmd.close(); kn.cn.close();
        return x;
    }

    // Số sách theo từng loại
    public ArrayList<ThongKeLoai> getSoSachTheoLoai() throws Exception {
        ArrayList<ThongKeLoai> ds = new ArrayList<>();
        KetNoi kn = new KetNoi();
    	kn.ketnoi();
        String sql = "SELECT loai.tenloai, COUNT(*) AS SoSach "
                   + "FROM sach JOIN loai ON sach.maloai = loai.maloai "
                   + "GROUP BY loai.tenloai";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        ResultSet rs = cmd.executeQuery();
        while (rs.next()) {
            ds.add(new ThongKeLoai(
                rs.getString("tenloai"),
                rs.getInt("SoSach")
            ));
        }
        rs.close(); cmd.close(); kn.cn.close();
        return ds;
    }
}
