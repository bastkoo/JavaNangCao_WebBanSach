package modal;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class TrangChuDAO {

    // 1. Lấy danh sách hóa đơn hôm nay (Dựa trên View vtrangchu bạn cung cấp)
    public ArrayList<HoaDonHomNay> getHoaDonHomNay() throws Exception {
        ArrayList<HoaDonHomNay> ds = new ArrayList<>();
        KetNoi kn = new KetNoi();
        kn.ketnoi();
        // View này đã lọc sẵn GETDATE() theo đề bài
        String sql = "SELECT * FROM vtrangchu ORDER BY MaHoaDon DESC"; 
        PreparedStatement pstm = kn.cn.prepareStatement(sql);
        ResultSet rs = pstm.executeQuery();
        while (rs.next()) {
            ds.add(new HoaDonHomNay(
                rs.getInt("makh"),
                rs.getString("hoten"),
                rs.getLong("tongsoluong"),
                rs.getLong("tonggia"),
                rs.getInt("MaHoaDon"),
                rs.getLong("thanhtien"),
                rs.getDate("NgayMua"),
                rs.getBoolean("damua")
            ));
        }
        rs.close(); pstm.close(); kn.cn.close();
        return ds;
    }

    // 2. Lấy sách sắp hết hàng (SoLuong <= 5)
    public ArrayList<Sach> getSachSapHet() throws Exception {
        ArrayList<Sach> ds = new ArrayList<>();
        KetNoi kn = new KetNoi();
        kn.ketnoi();
        String sql = "SELECT masach, tensach, soluong, gia, anh, maloai, sotap, NgayNhap, tacgia FROM sach WHERE soluong <= 5 ORDER BY soluong ASC";
        PreparedStatement pstm = kn.cn.prepareStatement(sql);
        ResultSet rs = pstm.executeQuery();
        while (rs.next()) {
            ds.add(new Sach(
                rs.getString("masach"),
                rs.getString("tensach"),
                rs.getString("tacgia"),
                rs.getLong("soluong"),
                rs.getLong("gia"),
                rs.getString("anh"),
                rs.getString("maloai"),
                rs.getInt("sotap"),
                rs.getDate("NgayNhap")
            ));
        }
        rs.close(); pstm.close(); kn.cn.close();
        return ds;
    }

    // 3. Lấy doanh thu 3 tháng gần nhất (Phải truy vấn từ bảng gốc vì View vtrangchu chỉ có hôm nay)
    public ArrayList<ThongKe> getDoanhThu3Thang() throws Exception {
        ArrayList<ThongKe> ds = new ArrayList<>();
        KetNoi kn = new KetNoi();
        kn.ketnoi();
        
        // SQL Server Query: Tính tổng tiền các hóa đơn ĐÃ MUA trong 3 tháng qua
        String sql = "SELECT MONTH(h.NgayMua) as Thang, YEAR(h.NgayMua) as Nam, " +
                     "SUM(c.SoLuongMua * s.gia) as TongTien " +
                     "FROM hoadon h " +
                     "JOIN ChiTietHoaDon c ON h.MaHoaDon = c.MaHoaDon " +
                     "JOIN sach s ON c.MaSach = s.masach " +
                     "WHERE h.damua = 1 AND h.NgayMua >= DATEADD(MONTH, -3, GETDATE()) " +
                     "GROUP BY YEAR(h.NgayMua), MONTH(h.NgayMua) " +
                     "ORDER BY Nam ASC, Thang ASC";
                     
        PreparedStatement pstm = kn.cn.prepareStatement(sql);
        ResultSet rs = pstm.executeQuery();
        while (rs.next()) {
            ds.add(new ThongKe(
                rs.getInt("Thang"),
                rs.getInt("Nam"),
                rs.getLong("TongTien")
            ));
        }
        rs.close(); pstm.close(); kn.cn.close();
        return ds;
    }
    //Xóa hóa đơn quá hạn
    public void xoaHoaDon() throws Exception {
    	KetNoi kn = new KetNoi();
    	kn.ketnoi();
    	String sql = "DELETE FROM hoadon\r\n"
    			+ "WHERE NgayMua < DATEADD(day,-15,getdate()) AND damua = 0";
    	PreparedStatement pstm = kn.cn.prepareStatement(sql);
    	int result = pstm.executeUpdate();
    	if (result>0) System.out.println("Da xoa het hoa don qua han 15 ngay");
    	pstm.close(); kn.cn.close();
    }
}