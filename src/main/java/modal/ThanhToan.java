package modal;

public class ThanhToan {
	private String tenSach;
	private long soLuongMua;
	private String anh;
	private long thanhTien;
	private boolean daMua;
	private int maHoaDon;
	public String getTenSach() {
		return tenSach;
	}
	public void setTenSach(String tenSach) {
		this.tenSach = tenSach;
	}
	public long getSoLuongMua() {
		return soLuongMua;
	}
	public void setSoLuongMua(long soLuongMua) {
		this.soLuongMua = soLuongMua;
	}
	public String getAnh() {
		return anh;
	}
	public void setAnh(String anh) {
		this.anh = anh;
	}
	public long getThanhTien() {
		return thanhTien;
	}
	public void setThanhTien(long thanhTien) {
		this.thanhTien = thanhTien;
	}
	public boolean isDaMua() {
		return daMua;
	}
	public void setDaMua(boolean daMua) {
		this.daMua = daMua;
	}
	public ThanhToan(String tenSach, long soLuongMua, String anh, long thanhTien, boolean daMua, int maHoaDon) {
		super();
		this.tenSach = tenSach;
		this.soLuongMua = soLuongMua;
		this.anh = anh;
		this.thanhTien = thanhTien;
		this.daMua = daMua;
		this.maHoaDon=maHoaDon;
	}
	public ThanhToan() {
		super();
		// TODO Auto-generated constructor stub
	}
	public int getMaHoaDon() {
		return maHoaDon;
	}
	public void setMaHoaDon(int maHoaDon) {
		this.maHoaDon = maHoaDon;
	}
}
