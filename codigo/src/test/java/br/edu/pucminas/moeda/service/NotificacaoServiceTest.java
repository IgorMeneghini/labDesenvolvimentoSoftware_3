package br.edu.pucminas.moeda.service;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.doThrow;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.junit.jupiter.api.Assertions.assertDoesNotThrow;

import br.edu.pucminas.moeda.service.email.CanalEmail;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.test.util.ReflectionTestUtils;
import org.springframework.transaction.support.TransactionSynchronization;
import org.springframework.transaction.support.TransactionSynchronizationManager;

class NotificacaoServiceTest {

    private final CanalEmail canal = mock(CanalEmail.class);
    private final NotificacaoService service = new NotificacaoService(canal);

    @BeforeEach
    void abrirTransacao() {
        TransactionSynchronizationManager.initSynchronization();
    }

    @AfterEach
    void fecharTransacao() {
        TransactionSynchronizationManager.clearSynchronization();
    }

    private void confirmar() {
        TransactionSynchronizationManager.getSynchronizations().forEach(TransactionSynchronization::afterCommit);
    }

    @Test
    void desativadoNaoEnvia() {
        service.aposCommit("a@x.com", "s", "c");
        confirmar();

        verifyNoInteractions(canal);
    }

    @Test
    void enviaSomenteDepoisDoCommit() {
        ReflectionTestUtils.setField(service, "enabled", true);

        service.aposCommit("a@x.com", "s", "c");
        verifyNoInteractions(canal);
        confirmar();

        verify(canal).enviar("a@x.com", "s", "c");
    }

    @Test
    void falhaDoCanalNaoPropaga() {
        ReflectionTestUtils.setField(service, "enabled", true);
        doThrow(new IllegalStateException("fora do ar")).when(canal).enviar(any(), any(), any());

        service.aposCommit("a@x.com", "s", "c");

        assertDoesNotThrow(this::confirmar);
    }
}
