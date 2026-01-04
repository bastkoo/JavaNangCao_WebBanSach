package modal;

import java.sql.Date;

public class HoaDonDaTT {
	private int maKhachHang;
	private String hoTen;
	private int maHoaDon;
	private Date ngayMua;
	private boolean damua;
	public int getMaKhachHang() {
		return maKhachHang;
	}
	public void setMaKhachHang(int maKhachHang) {
		this.maKhachHang = maKhachHang;
	}
	public String getHoTen() {
		return hoTen;
	}
	public void setHoTen(String hoTen) {
		this.hoTen = hoTen;
	}
	public int getMaHoaDon() {
		return maHoaDon;
	}
	public void setMaHoaDon(int maHoaDon) {
		this.maHoaDon = maHoaDon;
	}
	public Date getNgayMua() {
		return ngayMua;
	}
	public void setNgayMua(Date ngayMua) {
		this.ngayMua = ngayMua;
	}
	public boolean isDamua() {
		return damua;
	}
	public void setDamua(boolean damua) {
		this.damua = damua;
	}
	public HoaDonDaTT(int maKhachHang, String hoTen, int maHoaDon, Date ngayMua, boolean damua) {
		super();
		this.maKhachHang = maKhachHang;
		this.hoTen = hoTen;
		this.maHoaDon = maHoaDon;
		this.ngayMua = ngayMua;
		this.damua = damua;
	}
	public HoaDonDaTT() {
		super();
		// TODO Auto-generated constructor stub
	}
	
}
