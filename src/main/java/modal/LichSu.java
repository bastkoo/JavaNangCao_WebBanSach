package modal;

public class LichSu {
	private String tenSach;
	private long soLuongMua;
	private String anh;
	private long thanhTien;
	private boolean daMua;
	private long maHoaDon;
	public long getMaHoaDon() {
		return maHoaDon;
	}
	public void setMaHoaDon(long maHoaDon) {
		this.maHoaDon = maHoaDon;
	}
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
	public LichSu() {
		super();
		// TODO Auto-generated constructor stub
	}
	public LichSu(String tenSach, long soLuongMua, String anh, long thanhTien, boolean daMua, long maHoaDon) {
		super();
		this.tenSach = tenSach;
		this.soLuongMua = soLuongMua;
		this.anh = anh;
		this.thanhTien = thanhTien;
		this.daMua = daMua;
		this.maHoaDon = maHoaDon;
	}


}
