package modal;

import java.util.ArrayList;

public class giohangbo {
	sachdao s = new sachdao();
	giohangdao ghdao = new giohangdao();
	ArrayList<Sach> ds;

	private ArrayList<GioHang> gh = new ArrayList<>();


	public ArrayList<GioHang> getGh() {
		return gh;
	}
	public void Them(String ms, String ts, long gia ) {
		int n = gh.size();
		for (int i=0; i<n;i++) {
			if (gh.get(i).getMaSach().trim().toUpperCase().equals(ms.trim().toUpperCase())) {
				long sl = gh.get(i).getSoLuong()+1;
				gh.get(i).setSoLuong(sl);
				return;
			}
		}

			try {if (ds==null) {
				ds = s.getSach();
			}
			} catch (Exception e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		int n1 = ds.size();
		for (int i=0;i<n1;i++) {
			if (ds.get(i).getMaSach().trim().toUpperCase().equals(ms.trim().toUpperCase())) {
				ds.get(i).setSoLuong(1);
				GioHang s = new GioHang(ms,ts,ds.get(i).getTacGia(),ds.get(i).getSoLuong(),gia,ds.get(i).getAnh());
				gh.add(s);
			}
		}

	}
	public void Xoa(String ms) {
		int n = gh.size();
		for (int i=0;i<n;i++) {
			if (gh.get(i).getMaSach().trim().toUpperCase().equals(ms.trim().toUpperCase())) {
				gh.remove(i);
				return;
			}
		}
	}
	public void Sua(String ms, String sl) {
		try {
		int n = gh.size();
		for (int i=0;i<n;i++) {
			if (gh.get(i).getMaSach().trim().toUpperCase().equals(ms.trim().toUpperCase())) {
				long s = Long.parseLong(sl);
				if (s==0||s<0) {
					gh.remove(i);
					return;
				}
				else {
					gh.get(i).setSoLuong(s);
				}
			}
		}}catch (Exception E) {
			E.printStackTrace();
		}
	}
	public long tongTien() {
		int n = gh.size();
		long T = 0;
		for (int i=0;i<n;i++) {
			T = T + gh.get(i).getThanhTien();
		}
		return T;
	}
	public void XoaAll() {
		gh.clear();
	}
	public int hoaDon(long makh) throws Exception {
		return ghdao.hoaDon(makh);
	}
	public long getMaHD(long makh) throws Exception {
		return ghdao.getMaHD(makh);
	}
	public long themChiTietHD (String maSach, long soLuong, long maHD) throws Exception {
		return ghdao.themChiTietHD(maSach, soLuong, maHD);
	}
}
