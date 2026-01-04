package modal;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
//dao là lấy dữ liệu về từ data
public class sachdao {
	public ArrayList<Sach> getSach() throws Exception{
		ArrayList<Sach> ds = new ArrayList<>();
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		String sql = "select *  from sach";
		PreparedStatement pstm = kn.cn.prepareStatement(sql);
		ResultSet rs = pstm.executeQuery();
		while (rs.next()) {
			String masach = rs.getString("masach");
			String tenSach = rs.getString("tensach");
			int soLuong = rs.getInt("soluong");
			long gia = rs.getLong("gia");
			String maloai = rs.getString("maloai");
			String anh = rs.getString("anh");
			String tacgia = rs.getString("tacgia");
			int soTap = rs.getInt("sotap");
			Date ngayNhap = rs.getDate("NgayNhap");
			ds.add(new Sach(masach,tenSach, tacgia,soLuong,gia,anh,maloai,soTap, ngayNhap ));
		}
		rs.close(); pstm.close(); kn.cn.close();
		return ds;
	}
	public int soLuongSach() throws Exception {
		int sl = 0;
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		Connection conn = kn.cn;
		String sql = "select count(*) as 'sl' from sach";
		PreparedStatement pstm = conn.prepareStatement(sql);
		ResultSet rs = pstm.executeQuery();
		while (rs.next()) {
			sl = rs.getInt("sl");
		}
		rs.close(); pstm.close(); conn.close();
		return sl;
	}
	public ArrayList<Sach> getSachPT(int trang) throws Exception{
		ArrayList<Sach> ds = new ArrayList<>();
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		String sql = "declare @trang int = ?\r\n"
				+ "select * from sach order by masach offset (@trang-1)*8 rows fetch next 8 rows only";
		PreparedStatement pstm = kn.cn.prepareStatement(sql);
		pstm.setInt(1, trang);
		ResultSet rs = pstm.executeQuery();
		while (rs.next()) {
			String masach = rs.getString("masach");
			String tenSach = rs.getString("tensach");
			int soLuong = rs.getInt("soluong");
			long gia = rs.getLong("gia");
			String maloai = rs.getString("maloai");
			String anh = rs.getString("anh");
			String tacgia = rs.getString("tacgia");
			int soTap = rs.getInt("sotap");
			Date ngayNhap = rs.getDate("NgayNhap");
			ds.add(new Sach(masach,tenSach, tacgia,soLuong,gia,anh,maloai,soTap, ngayNhap ));
		}
		rs.close(); pstm.close(); kn.cn.close();
		return ds;
	}
	public ArrayList<Sach> getSachPL(int trang, String tenLoai) throws Exception{
		ArrayList<Sach> ds = new ArrayList<>();
		tenLoai = tenLoai.trim().toLowerCase();
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		String sql = "declare @trang int = ?\r\n"
				+ " select * from sach s join loai l on s.maloai = l.maloai\r\n"
				+ " where s.maloai = ?\r\n"
				+ "  order by masach offset (@trang-1)*8 rows fetch next 8 rows only";
		PreparedStatement pstm = kn.cn.prepareStatement(sql);
		pstm.setInt(1, trang);
		pstm.setString(2, tenLoai);
		ResultSet rs = pstm.executeQuery();
		while (rs.next()) {
			String masach = rs.getString("masach");
			String tenSach = rs.getString("tensach");
			int soLuong = rs.getInt("soluong");
			long gia = rs.getLong("gia");
			String maloai = rs.getString("maloai");
			String anh = rs.getString("anh");
			String tacgia = rs.getString("tacgia");
			int soTap = rs.getInt("sotap");
			Date ngayNhap = rs.getDate("NgayNhap");
			ds.add(new Sach(masach,tenSach, tacgia,soLuong,gia,anh,maloai,soTap, ngayNhap ));
		}
		rs.close(); pstm.close(); kn.cn.close();
		return ds;
	}
	public int soSachPL(String tenLoai) throws Exception {
		int sl = 0;
		tenLoai = tenLoai.trim().toLowerCase();
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		String sql = " select count(*) as 'sl' from sach s join loai l on s.maloai = l.maloai\r\n"
				+ " where s.maloai = ?";
		PreparedStatement pstm = kn.cn.prepareStatement(sql);
		pstm.setString(1, tenLoai);
		ResultSet rs = pstm.executeQuery();
		while (rs.next()) {
			sl = rs.getInt("sl");
		}
		rs.close(); pstm.close(); kn.cn.close();
		return sl;
	}
	public ArrayList<Sach> timTheoMa(int trang,String key) throws Exception{
		ArrayList<Sach> ds = new ArrayList<>();
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		String ma = '%'+key.trim()+'%';
		Connection conn = kn.cn;
		String sql = "declare @trang int = ?\r\n"
				+ "select * from sach\r\n"
				+ "where tensach like ? or tacgia like ?\r\n"
				+ "order by masach offset (?-1)*8 rows fetch next 8 rows only";
		PreparedStatement pstm = conn.prepareStatement(sql);
		pstm.setInt(1, trang);
		pstm.setString(2, ma);
		pstm.setString(3, ma);
		pstm.setInt(4, trang);
		ResultSet rs = pstm.executeQuery();
		while (rs.next()) {
			String maSach = rs.getString("masach");
			String tenSach = rs.getString("tensach");
			String tacGia = rs.getString("tacgia");
			long sl = rs.getLong("soluong");
			long gia = rs.getLong("gia");
			String anh = rs.getString("anh");
			String ml = rs.getString("maloai");
			int soTap = rs.getInt("sotap");
			Date ngayNhap = rs.getDate("NgayNhap");
			ds.add(new Sach(maSach,tenSach, tacGia,sl,gia,anh,ml,soTap, ngayNhap ));
		}
		rs.close(); pstm.close(); kn.cn.close();
		return ds;
	}
	public int SLtimTheoMa(String key) throws Exception{
		int count = 0;
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		String ma = '%'+key.trim()+'%';
		Connection conn = kn.cn;
		String sql ="select count(*) from sach\r\n"
				+ "where tensach like ? or tacgia like ?\r\n";
		PreparedStatement pstm = conn.prepareStatement(sql);
		pstm.setString(1, ma);
		pstm.setString(2, ma);
		ResultSet rs = pstm.executeQuery();
		while (rs.next()) {
			count++;
		}
		rs.close(); pstm.close(); kn.cn.close();
		return count;
	}
	public void themSach(String maSach, String tenSach, String tacGia, long soLuong, long gia, String anh, String maLoai, int soTap, Date ngayNhap) throws Exception {
		int result = 0;
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		String sql = "INSERT INTO sach (masach, tensach, tacgia, soluong, gia, anh, maloai, sotap, NgayNhap)\r\n"
				+ "VALUES (?,?,?,?,?,?,?,?,?)";
		PreparedStatement pstm = kn.cn.prepareStatement(sql);
		pstm.setString(1,maSach);
		pstm.setString(2, tenSach);
		pstm.setString(3,tacGia);
		pstm.setLong(4, soLuong);
		pstm.setLong(5, gia);
		pstm.setString(6, anh);
		pstm.setString(7, maLoai);
		pstm.setInt(8, soTap);
		pstm.setDate(9, ngayNhap);
		result = pstm.executeUpdate();
		if (result>0) System.out.println("Thêm sách thành công!");
		pstm.close(); kn.cn.close();
	}
	public void XoaSach(String maSach) throws Exception {
		int result = 0;
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		String sql = "DELETE sach\r\n"
				+ "WHERE masach = ?";
		PreparedStatement pstm = kn.cn.prepareStatement(sql);
		pstm.setString(1,maSach);
		result = pstm.executeUpdate();
		if (result>0) System.out.println("Xóa sách thành công!");
		pstm.close(); kn.cn.close();
	}
	public void suaSLSach(String maSach, long soLuong) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		int result = 0;
		String sql = "UPDATE sach\r\n"
				+ "SET soluong = ?\r\n"
				+ "WHERE masach = ?";
		PreparedStatement pstm = kn.cn.prepareStatement(sql);
		pstm.setLong(1, soLuong);
		pstm.setString(2, maSach);
		result = pstm.executeUpdate();
		if (result>0) System.out.println("Cập nhật số lượng thành công.");
		pstm.close(); kn.cn.close();
	}
}