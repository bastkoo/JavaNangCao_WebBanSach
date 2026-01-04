package modal;

import java.util.ArrayList;

public class TrangChuBO {
    TrangChuDAO dao = new TrangChuDAO();

    public ArrayList<HoaDonHomNay> getHoaDonHomNay() throws Exception {
        return dao.getHoaDonHomNay();
    }

    public ArrayList<Sach> getSachSapHet() throws Exception {
        return dao.getSachSapHet();
    }
    
    public ArrayList<ThongKe> getDoanhThu3Thang() throws Exception {
        return dao.getDoanhThu3Thang();
    }

    // Hàm tính tổng thu nhập hôm nay (chỉ tính đơn đã mua)
    public long tinhTongThuNhapHomNay(ArrayList<HoaDonHomNay> list) {
        long tong = 0;
        for (HoaDonHomNay hd : list) {
            if (hd.isDamua()) {
                tong += hd.getThanhtien();
            }
        }
        return tong;
    }
    public void xoaHoaDon() throws Exception {
    	dao.xoaHoaDon();
    }
}