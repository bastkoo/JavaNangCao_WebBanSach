package modal;

import java.sql.Connection;
import java.sql.DriverManager;

public class KetNoi {
	public Connection cn;
	public void ketnoi() throws Exception{
	   Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
	   cn= DriverManager.getConnection("jdbc:sqlserver://DESKTOP-LSGVSBP:1433;databaseName=QlSach;user=sa; password=123");
	   System.out.println("Da ket noi");
	}
}
