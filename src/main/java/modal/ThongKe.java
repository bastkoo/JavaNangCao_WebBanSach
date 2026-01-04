package modal;

public class ThongKe {
    private int thang;
    private int nam;
    private long tongDoanhThu;

    public ThongKe(int thang, int nam, long tongDoanhThu) {
        this.thang = thang;
        this.nam = nam;
        this.tongDoanhThu = tongDoanhThu;
    }
    // Getters and Setters
    public int getThang() { return thang; }
    public long getTongDoanhThu() { return tongDoanhThu; }
	public ThongKe() {
		super();
		// TODO Auto-generated constructor stub
	}
    
}