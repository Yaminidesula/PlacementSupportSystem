package com.university.placement.util;

import java.util.Properties;
import javax.mail.*;
import javax.mail.internet.*;

public class EmailUtility {

    public static boolean sendEmail(String to, String subject, String messageText) {
        String host = "smtp.gmail.com";
        final String user = "jntugvplacementportal15@gmail.com";  // your Gmail
        final String pass = "ovop jvsm viya odsq";                   // 16-char App Password

        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", host);
        props.put("mail.smtp.port", "587");

        try {
            Session session = Session.getInstance(props, new Authenticator() {
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(user, pass);
                }
            });

            Message msg = new MimeMessage(session);
            msg.setFrom(new InternetAddress(user, "JNTUGV Placement Portal"));
            msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(to));
            msg.setSubject(subject);
            msg.setText(messageText);

            Transport.send(msg);
            System.out.println("✅ Email sent successfully to: " + to);
            return true;

        } catch (AuthenticationFailedException ae) {
            System.err.println("❌ Authentication Failed! Check Gmail App Password or enable 'Less Secure App Access'.");
            ae.printStackTrace();
        } catch (MessagingException me) {
            System.err.println("❌ Email Sending Failed! SMTP or internet issue.");
            me.printStackTrace();
        } catch (Exception e) {
            System.err.println("❌ Unexpected Error while sending email.");
            e.printStackTrace();
        }

        return false;
    }
}
