package br.edu.pucminas.moeda.service.email;

import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;

/** Envio por SMTP (uso local). */
public class SmtpCanal implements CanalEmail {
    private final JavaMailSender sender;
    private final String from;

    public SmtpCanal(JavaMailSender sender, String from) {
        this.sender = sender;
        this.from = from;
    }

    @Override
    public void enviar(String destinatario, String assunto, String corpo) {
        SimpleMailMessage msg = new SimpleMailMessage();
        msg.setFrom(from);
        msg.setTo(destinatario);
        msg.setSubject(assunto);
        msg.setText(corpo);
        sender.send(msg);
    }
}
