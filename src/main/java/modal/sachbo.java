package modal;

import java.sql.Date;
import java.util.ArrayList;

public class sachbo {
	sachdao sdao = new sachdao();
	ArrayList<Sach> ds;
	public ArrayList<Sach> getSach() throws Exception{
		ds = sdao.getSach();
		return ds;
	}
	public ArrayList<Sach> TimMa(String maLoai) throws Exception{
		ArrayList<Sach> tam = new ArrayList<>();
		for (Sach s: ds) {
			if (s.getMaLoai().trim().toLowerCase().contains(maLoai.trim().toLowerCase())) {
				tam.add(s);
			}
		}

		return tam;
	}
	public ArrayList<Sach> Tim(String key) throws Exception{
		ArrayList<Sach> tam = new ArrayList<>();
		for (Sach s: ds) {
			if (s.getTenSach().trim().toLowerCase().contains(key.trim().toLowerCase())||
					s.getTacGia().trim().toLowerCase().contains(key.trim().toLowerCase())) {
				tam.add(s);
			}
		}
		return tam;
	}
	public ArrayList<Sach> getSachPL(int trang, String tenLoai) throws Exception{
		return sdao.getSachPL(trang, tenLoai);
	}
	public int soSachPL(String tenLoai) throws Exception {
		return sdao.soSachPL(tenLoai);
	}
	public int soLuongSach() throws Exception {
		return sdao.soLuongSach();
	}
	public ArrayList<Sach> getSachPT(int trang) throws Exception{
		return sdao.getSachPT(trang);
	}
	public ArrayList<Sach> timTheoMa(int trang,String key) throws Exception{
		return sdao.timTheoMa(trang, key);
	}
	public int SLtimTheoMa(String key) throws Exception{
		return sdao.SLtimTheoMa(key);
	}
	public void themSach(String maSach, String tenSach, String tacGia, long soLuong, long gia, String anh, String maLoai, int soTap, Date ngayNhap) throws Exception {
		sdao.themSach(maSach, tenSach, tacGia, soLuong, gia, anh, maLoai, soTap, ngayNhap);
	}
	public void XoaSach(String maSach) throws Exception {
		sdao.XoaSach(maSach);
	}
	public void suaSLSach(String maSach, long soLuong) throws Exception {
		sdao.suaSLSach(maSach, soLuong);
	}
}
