package modal;

public class khachhangbo {
	KhachHangdao khdao = new KhachHangdao();

	public KhachHang ktDangNhap(String tendn, String pass) throws Exception {
		String passMD5 = MD5.encrypt(pass);
		return khdao.ktDangNhap(tendn, passMD5);
	}

	public int themKhachHang(String ht, String dc, String sdt, String email, String tk, String mk) throws Exception {
		String md5Pass = MD5.encrypt(mk);
		return khdao.themKhachHang(ht, dc, sdt, email, tk, md5Pass);
	}
	public boolean quyen(String tk) throws Exception {
		return khdao.quyen(tk);
	}
}
