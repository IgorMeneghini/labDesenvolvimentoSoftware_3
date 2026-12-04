package br.edu.pucminas.moeda.config;

import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.mockito.Mockito.mock;

import br.edu.pucminas.moeda.service.email.BrevoCanal;
import br.edu.pucminas.moeda.service.email.SmtpCanal;
import org.junit.jupiter.api.Test;
import org.springframework.mail.javamail.JavaMailSender;

class CanalEmailConfigTest {

    private final CanalEmailConfig config = new CanalEmailConfig();
    private final JavaMailSender sender = mock(JavaMailSender.class);

    @Test
    void semChaveDoBrevoUsaSmtp() {
        assertInstanceOf(SmtpCanal.class, config.canalEmail(sender, "de@x.com", " "));
    }

    @Test
    void comChaveDoBrevoUsaBrevo() {
        assertInstanceOf(BrevoCanal.class, config.canalEmail(sender, "de@x.com", "chave"));
    }
}
