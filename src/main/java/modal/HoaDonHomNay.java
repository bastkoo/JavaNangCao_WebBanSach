package modal;

import java.sql.Date;

public class HoaDonHomNay {
	private int makh;
	private String hoten;
	private long tongsoluong;
	private long tonggia;
	private int MaHoaDon;
	private long thanhtien;
	private Date NgayMua;
	private boolean damua;
	public int getMakh() {
		return makh;
	}
	public void setMakh(int makh) {
		this.makh = makh;
	}
	public String getHoten() {
		return hoten;
	}
	public void setHoten(String hoten) {
		this.hoten = hoten;
	}
	public long getTongsoluong() {
		return tongsoluong;
	}
	public void setTongsoluong(long tongsoluong) {
		this.tongsoluong = tongsoluong;
	}
	public long getTonggia() {
		return tonggia;
	}
	public void setTonggia(long tonggia) {
		this.tonggia = tonggia;
	}
	public int getMaHoaDon() {
		return MaHoaDon;
	}
	public void setMaHoaDon(int maHoaDon) {
		MaHoaDon = maHoaDon;
	}
	public long getThanhtien() {
		return thanhtien;
	}
	public void setThanhtien(long thanhtien) {
		this.thanhtien = thanhtien;
	}
	public Date getNgayMua() {
		return NgayMua;
	}
	public void setNgayMua(Date ngayMua) {
		NgayMua = ngayMua;
	}
	public boolean isDamua() {
		return damua;
	}
	public void setDamua(boolean damua) {
		this.damua = damua;
	}
	public HoaDonHomNay(int makh, String hoten, long tongsoluong, long tonggia, int maHoaDon, long thanhtien,
			Date ngayMua, boolean damua) {
		super();
		this.makh = makh;
		this.hoten = hoten;
		this.tongsoluong = tongsoluong;
		this.tonggia = tonggia;
		MaHoaDon = maHoaDon;
		this.thanhtien = thanhtien;
		NgayMua = ngayMua;
		this.damua = damua;
	}
	public HoaDonHomNay() {
		super();
		// TODO Auto-generated constructor stub
	}
	
}
