package modal;

import java.util.ArrayList;

public class thanhtoanbo {
	thanhtoandao ttdao = new thanhtoandao();
	public ArrayList<ThanhToan> dstt (long makh) throws Exception{
		return ttdao.dstt(makh);
	}
}
