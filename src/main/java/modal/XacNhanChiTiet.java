package modal;

public class XacNhanChiTiet {
	private int maHoaDon;
	private int maChiTietHD;
	private String hoTen;
	private String tenSach;
	private int soLuongMua;
	private long gia;
	private long thanhTien;
	private boolean daMua;
	public int getMaHoaDon() {
		return maHoaDon;
	}
	public void setMaHoaDon(int maHoaDon) {
		this.maHoaDon = maHoaDon;
	}
	public int getMaChiTietHD() {
		return maChiTietHD;
	}
	public void setMaChiTietHD(int maChiTietHD) {
		this.maChiTietHD = maChiTietHD;
	}
	public String getHoTen() {
		return hoTen;
	}
	public void setHoTen(String hoTen) {
		this.hoTen = hoTen;
	}
	public String getTenSach() {
		return tenSach;
	}
	public void setTenSach(String tenSach) {
		this.tenSach = tenSach;
	}
	public int getSoLuongMua() {
		return soLuongMua;
	}
	public void setSoLuongMua(int soLuongMua) {
		this.soLuongMua = soLuongMua;
	}
	public long getGia() {
		return gia;
	}
	public void setGia(long gia) {
		this.gia = gia;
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
	public XacNhanChiTiet(int maHoaDon, int maChiTietHD, String hoTen, String tenSach, int soLuongMua, long gia,
			long thanhTien, boolean daMua) {
		super();
		this.maHoaDon = maHoaDon;
		this.maChiTietHD = maChiTietHD;
		this.hoTen = hoTen;
		this.tenSach = tenSach;
		this.soLuongMua = soLuongMua;
		this.gia = gia;
		this.thanhTien = thanhTien;
		this.daMua = daMua;
	}
	public XacNhanChiTiet() {
		super();
		// TODO Auto-generated constructor stub
	}
	
}
