package modal;

public class ThongKeLoai {
	private String tenloai;
    private int sosach;

    public ThongKeLoai(String tenloai, int sosach) {
        this.tenloai = tenloai;
        this.sosach = sosach;
    }

    public String getTenloai() { return tenloai; }
    public void setTenloai(String tenloai) { this.tenloai = tenloai; }

    public int getSosach() { return sosach; }
    public void setSosach(int sosach) { this.sosach = sosach; }
}
