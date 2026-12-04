package br.edu.pucminas.moeda.service.email;

import java.util.List;
import java.util.Map;
import org.springframework.http.MediaType;
import org.springframework.web.client.RestClient;

/** Envio pela API HTTP do Brevo: funciona em hospedagens que bloqueiam as portas SMTP (ex.: Render gratuito). */
public class BrevoCanal implements CanalEmail {
    private static final String BREVO_URL = "https://api.brevo.com/v3/smtp/email";

    private final RestClient http;
    private final String apiKey;
    private final String from;

    public BrevoCanal(RestClient http, String apiKey, String from) {
        this.http = http;
        this.apiKey = apiKey;
        this.from = from;
    }

    @Override
    public void enviar(String destinatario, String assunto, String corpo) {
        http.post()
                .uri(BREVO_URL)
                .header("api-key", apiKey)
                .contentType(MediaType.APPLICATION_JSON)
                .body(Map.of(
                        "sender", Map.of("email", from, "name", "Moeda Estudantil"),
                        "to", List.of(Map.of("email", destinatario)),
                        "subject", assunto,
                        "textContent", corpo))
                .retrieve()
                .toBodilessEntity();
    }
}
