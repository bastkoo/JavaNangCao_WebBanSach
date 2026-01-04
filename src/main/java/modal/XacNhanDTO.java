package modal;

public class XacNhanDTO {
    private long maHoaDon;
    private long makh;
    private String hoTen;
    private int soLuong;
    private long thanhTien;
    private String email;
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public XacNhanDTO(long maHoaDon, long makh, String hoTen, int soLuong, long thanhTien, String email) {
		super();
		this.maHoaDon = maHoaDon;
		this.makh = makh;
		this.hoTen = hoTen;
		this.soLuong = soLuong;
		this.thanhTien = thanhTien;
		this.email = email;
	}
	public long getMaHoaDon() {
		return maHoaDon;
	}
	public void setMaHoaDon(long maHoaDon) {
		this.maHoaDon = maHoaDon;
	}
	public long getMakh() {
		return makh;
	}
	public void setMakh(long makh) {
		this.makh = makh;
	}
	public String getHoTen() {
		return hoTen;
	}
	public void setHoTen(String hoTen) {
		this.hoTen = hoTen;
	}
	public int getSoLuong() {
		return soLuong;
	}
	public void setSoLuong(int soLuong) {
		this.soLuong = soLuong;
	}
	public long getThanhTien() {
		return thanhTien;
	}
	public void setThanhTien(long thanhTien) {
		this.thanhTien = thanhTien;
	}
	public XacNhanDTO() {
		super();
		// TODO Auto-generated constructor stub
	}
    
}