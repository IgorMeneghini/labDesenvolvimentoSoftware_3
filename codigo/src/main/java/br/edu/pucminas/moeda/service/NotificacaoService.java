package br.edu.pucminas.moeda.service;

import java.time.Duration;
import java.util.List;
import java.util.Map;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.MediaType;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;
import org.springframework.transaction.support.TransactionSynchronization;
import org.springframework.transaction.support.TransactionSynchronizationManager;
import org.springframework.web.client.RestClient;

@Service
public class NotificacaoService {
    private static final Logger log = LoggerFactory.getLogger(NotificacaoService.class);
    private static final String BREVO_URL = "https://api.brevo.com/v3/smtp/email";

    private final JavaMailSender sender;
    private final RestClient http;
    @Value("${app.mail.enabled:false}")
    private boolean enabled;
    @Value("${app.mail.from:no-reply@moeda.local}")
    private String from;
    @Value("${app.mail.brevo-api-key:}")
    private String brevoApiKey;

    public NotificacaoService(JavaMailSender sender) {
        this.sender = sender;
        SimpleClientHttpRequestFactory factory = new SimpleClientHttpRequestFactory();
        factory.setConnectTimeout(Duration.ofSeconds(10));
        factory.setReadTimeout(Duration.ofSeconds(10));
        this.http = RestClient.builder().requestFactory(factory).build();
    }

    public void aposCommit(String destinatario, String assunto, String corpo) {
        if (!enabled)
            return;
        TransactionSynchronizationManager.registerSynchronization(new TransactionSynchronization() {
            @Override
            public void afterCommit() {
                try {
                    enviar(destinatario, assunto, corpo);
                } catch (Exception e) {
                    log.error("Falha ao enviar email para {}", destinatario, e);
                }
            }
        });
    }

    private void enviar(String destinatario, String assunto, String corpo) {
        if (brevoApiKey != null && !brevoApiKey.isBlank()) {
            // API HTTP: funciona em hospedagens que bloqueiam as portas SMTP (ex.: Render gratuito)
            http.post()
                    .uri(BREVO_URL)
                    .header("api-key", brevoApiKey)
                    .contentType(MediaType.APPLICATION_JSON)
                    .body(Map.of(
                            "sender", Map.of("email", from, "name", "Moeda Estudantil"),
                            "to", List.of(Map.of("email", destinatario)),
                            "subject", assunto,
                            "textContent", corpo))
                    .retrieve()
                    .toBodilessEntity();
            return;
        }
        SimpleMailMessage msg = new SimpleMailMessage();
        msg.setFrom(from);
        msg.setTo(destinatario);
        msg.setSubject(assunto);
        msg.setText(corpo);
        sender.send(msg);
    }
}
