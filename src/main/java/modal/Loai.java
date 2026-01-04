package modal;

public class Loai {
	private String maLoai;
	private String tenLoai;
	//Phat sinh 2 hàm tao
	// set và get
	public String getMaLoai() {
		return maLoai;
	}
	public Loai() {
		super();
	}
	public Loai(String maLoai, String tenLoai) {
		super();
		this.maLoai = maLoai;
		this.tenLoai = tenLoai;
	}
	public void setMaLoai(String maLoai) {
		this.maLoai = maLoai;
	}
	public String getTenLoai() {
		return tenLoai;
	}
	public void setTenLoai(String tenLoai) {
		this.tenLoai = tenLoai;
	}

}
