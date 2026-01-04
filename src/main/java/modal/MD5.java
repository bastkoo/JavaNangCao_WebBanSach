package modal;

import java.security.MessageDigest;

public class MD5 {
	 public static String encrypt(String src) {
	        try {
	            MessageDigest md = MessageDigest.getInstance("MD5");
	            byte[] hash = md.digest(src.getBytes("UTF-8"));
	            StringBuilder sb = new StringBuilder();
	            for (byte b : hash) {
	                sb.append(String.format("%02x", b));
	            }
	            return sb.toString();
	        } catch (Exception e) {
	            return null;
	        }
	    }
}
