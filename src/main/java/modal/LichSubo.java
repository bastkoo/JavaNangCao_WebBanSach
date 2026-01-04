package modal;

import java.util.ArrayList;

public class LichSubo {
	LichSudao lsdao = new LichSudao();
	public ArrayList<LichSu> getLichSu(long makh) throws Exception{
		return lsdao.getLichSu(makh);
	}
}
