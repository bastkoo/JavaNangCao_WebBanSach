package Controller;

import java.util.Properties;

import javax.mail.Authenticator;
import javax.mail.Message;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;

public class JavaMailUtil {
	// Nhớ thay email và mật khẩu ứng dụng của bạn vào đây
    private static final String MY_EMAIL = "vntrung981@gmail.com";
    private static final String MY_PASSWORD = "ehfm fxyk oiot zbvs";

    public static void sendMail(String recipient, String subject, String content) throws Exception {
        Properties props = new Properties();

        // Cấu hình cho Gmail (Bản 1.4.7 có thể cần thêm dòng ssl.protocols nếu lỗi)
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        // Dòng này giúp fix lỗi trên bản mail cũ nếu gặp
        props.put("mail.smtp.ssl.protocols", "TLSv1.2");

        Session session = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(MY_EMAIL, MY_PASSWORD);
            }
        });

        Message message = new MimeMessage(session);
        message.setFrom(new InternetAddress(MY_EMAIL));
        message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(recipient));
        message.setSubject(subject);
        message.setContent(content, "text/html; charset=UTF-8");

        Transport.send(message);
    }
}
