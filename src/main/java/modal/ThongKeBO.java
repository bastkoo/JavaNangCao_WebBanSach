package modal;

import java.util.ArrayList;

public class ThongKeBO {
    ThongKeDAO tkdao = new ThongKeDAO();

    public int tongSoSach() throws Exception {
        return tkdao.getTongSoSach();
    }

    public int tongSoLoai() throws Exception {
        return tkdao.getTongSoLoai();
    }

    public ArrayList<ThongKeLoai> soSachTheoLoai() throws Exception {
        return tkdao.getSoSachTheoLoai();
    }
}