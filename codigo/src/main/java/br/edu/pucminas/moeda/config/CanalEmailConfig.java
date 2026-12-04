package br.edu.pucminas.moeda.config;

import br.edu.pucminas.moeda.service.email.BrevoCanal;
import br.edu.pucminas.moeda.service.email.CanalEmail;
import br.edu.pucminas.moeda.service.email.SmtpCanal;
import java.time.Duration;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.web.client.RestClient;

/** Único ponto que decide qual canal de e-mail a aplicação usa. */
@Configuration
public class CanalEmailConfig {

    @Bean
    CanalEmail canalEmail(JavaMailSender sender,
            @Value("${app.mail.from:no-reply@moeda.local}") String from,
            @Value("${app.mail.brevo-api-key:}") String brevoApiKey) {
        if (brevoApiKey.isBlank())
            return new SmtpCanal(sender, from);
        SimpleClientHttpRequestFactory factory = new SimpleClientHttpRequestFactory();
        factory.setConnectTimeout(Duration.ofSeconds(10));
        factory.setReadTimeout(Duration.ofSeconds(10));
        return new BrevoCanal(RestClient.builder().requestFactory(factory).build(), brevoApiKey, from);
    }
}
