package br.edu.pucminas.moeda.service.email;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;
import static org.springframework.test.web.client.match.MockRestRequestMatchers.header;
import static org.springframework.test.web.client.match.MockRestRequestMatchers.jsonPath;
import static org.springframework.test.web.client.match.MockRestRequestMatchers.requestTo;
import static org.springframework.test.web.client.response.MockRestResponseCreators.withSuccess;

import org.junit.jupiter.api.Test;
import org.mockito.ArgumentCaptor;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.test.web.client.MockRestServiceServer;
import org.springframework.web.client.RestClient;

class CanaisEmailTest {

    @Test
    void smtpMontaMensagemComRemetenteDestinatarioAssuntoECorpo() {
        JavaMailSender sender = mock(JavaMailSender.class);

        new SmtpCanal(sender, "de@x.com").enviar("para@x.com", "Assunto", "Corpo");

        ArgumentCaptor<SimpleMailMessage> msg = ArgumentCaptor.forClass(SimpleMailMessage.class);
        verify(sender).send(msg.capture());
        assertEquals("de@x.com", msg.getValue().getFrom());
        assertArrayEquals(new String[] {"para@x.com"}, msg.getValue().getTo());
        assertEquals("Assunto", msg.getValue().getSubject());
        assertEquals("Corpo", msg.getValue().getText());
    }

    @Test
    void brevoEnviaChaveECorpoNoFormatoDaApi() {
        RestClient.Builder builder = RestClient.builder();
        MockRestServiceServer api = MockRestServiceServer.bindTo(builder).build();
        api.expect(requestTo("https://api.brevo.com/v3/smtp/email"))
                .andExpect(header("api-key", "chave"))
                .andExpect(jsonPath("$.sender.email").value("de@x.com"))
                .andExpect(jsonPath("$.sender.name").value("Moeda Estudantil"))
                .andExpect(jsonPath("$.to[0].email").value("para@x.com"))
                .andExpect(jsonPath("$.subject").value("Assunto"))
                .andExpect(jsonPath("$.textContent").value("Corpo"))
                .andRespond(withSuccess());

        new BrevoCanal(builder.build(), "chave", "de@x.com").enviar("para@x.com", "Assunto", "Corpo");

        api.verify();
    }
}
