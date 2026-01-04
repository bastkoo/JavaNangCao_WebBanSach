package modal;

import java.util.Date;

public class HoaDon {
    private long maHoaDon;
    private long maKhachHang;
    private Date ngayMua;
    private boolean daThanhToan;

    public HoaDon() {}

    public HoaDon(long maHoaDon, long maKhachHang, Date ngayMua, boolean daThanhToan) {
        this.maHoaDon = maHoaDon;
        this.maKhachHang = maKhachHang;
        this.ngayMua = ngayMua;
        this.daThanhToan = daThanhToan;
    }

    public long getMaHoaDon() {
        return maHoaDon;
    }

    public void setMaHoaDon(long maHoaDon) {
        this.maHoaDon = maHoaDon;
    }

    public long getMaKhachHang() {
        return maKhachHang;
    }

    public void setMaKhachHang(long maKhachHang) {
        this.maKhachHang = maKhachHang;
    }

    public Date getNgayMua() {
        return ngayMua;
    }

    public void setNgayMua(Date ngayMua) {
        this.ngayMua = ngayMua;
    }

    public boolean isDaThanhToan() {
        return daThanhToan;
    }

    public void setDaThanhToan(boolean daThanhToan) {
        this.daThanhToan = daThanhToan;
    }
}
