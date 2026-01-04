package modal;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class KhachHangdao {
	public KhachHang ktDangNhap(String tendn, String pass) throws Exception{
   	 //b1: Kết nối vao csdl
	      KetNoi kn= new KetNoi();
	      kn.ketnoi();
	    //b2: Thiet lap cau lenh sql
	      String sql= "select * from khachhang where tendn=? and pass=?";
	      PreparedStatement cmd= kn.cn.prepareStatement(sql);
	    //b3: Truyen tham so vao cau lẹnh sql (neu co)
	      cmd.setString(1, tendn);
	      cmd.setString(2,pass);
	      //b4: Cho thuc hien cau lenh sql
	      ResultSet rs= cmd.executeQuery();
	    //b5: Duyet rs va luu vao mang dong
	      KhachHang kh= null;
	      if(rs.next()) {//Neu dang nhap thanh cong
	    	  long makh=rs.getLong("makh");
	    	  String hoten=rs.getString("hoten");
	    	  String diachi=rs.getString("diachi");
	    	  String sodt=rs.getString("sodt");
	    	  String email=rs.getString("email");
	    	  kh= new KhachHang(makh, hoten, diachi, sodt, email, tendn, pass);
	      }
	    //b6: Dong  cac doi tuong dang mo: rs, ket noi
	      rs.close();kn.cn.close();
	      return kh;
   }
	public int themKhachHang(String ht, String dc, String sdt, String email, String tk, String mk) throws Exception {
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		int result = 0;
		String sql = "insert into KhachHang (hoten, diachi, email, sodt, tendn, pass, quyen)\r\n"
				+ "values (?, ?, ?, ?, ?, ?, ?)";
		PreparedStatement pstm = kn.cn.prepareStatement(sql);
		pstm.setString(1, ht);
		pstm.setString(2, dc);
		pstm.setString(4, sdt);
		pstm.setString(3, email);
		pstm.setString(5, tk);
		pstm.setString(6, mk);
		pstm.setBoolean(7, false);
		result = pstm.executeUpdate();
		return result;
	}

	public boolean quyen(String tk) throws Exception {
		boolean role = false;
		KetNoi kn = new KetNoi();
		kn.ketnoi();
		String sql = "select quyen\r\n"
				+ "from khachhang\r\n"
				+ "where tendn = ?";
		PreparedStatement pstm = kn.cn.prepareStatement(sql);
		pstm.setString(1, tk);
		ResultSet rs = pstm.executeQuery();
		while (rs.next()) {
			role = rs.getBoolean("quyen");
		}
		return role;
	}
}


