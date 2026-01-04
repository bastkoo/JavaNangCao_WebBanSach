package modal;

import java.util.ArrayList;

public class loaibo {
	loaidao ldao = new loaidao();
	public ArrayList<Loai> getLoai() throws Exception{
		return ldao.getLoai();
	}
	public int them(String ml, String tl) throws Exception {
        // Kiểm tra dữ liệu rỗng trước khi gọi DAO (nếu cần)
        if(ml.isEmpty() || tl.isEmpty()) return 0;
        return ldao.them(ml, tl);
    }
    
    public int sua(String ml, String tl) throws Exception {
        return ldao.sua(ml, tl);
    }
    
    public int xoa(String ml) throws Exception {
        return ldao.xoa(ml);
    }
}
