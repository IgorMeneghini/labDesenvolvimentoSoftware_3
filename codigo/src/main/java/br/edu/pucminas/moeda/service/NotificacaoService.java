package br.edu.pucminas.moeda.service;

import br.edu.pucminas.moeda.service.email.CanalEmail;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.support.TransactionSynchronization;
import org.springframework.transaction.support.TransactionSynchronizationManager;

@Service
public class NotificacaoService {
    private static final Logger log = LoggerFactory.getLogger(NotificacaoService.class);

    private final CanalEmail canal;
    @Value("${app.mail.enabled:false}")
    private boolean enabled;

    public NotificacaoService(CanalEmail canal) {
        this.canal = canal;
    }

    public void aposCommit(String destinatario, String assunto, String corpo) {
        if (!enabled)
            return;
        TransactionSynchronizationManager.registerSynchronization(new TransactionSynchronization() {
            @Override
            public void afterCommit() {
                try {
                    canal.enviar(destinatario, assunto, corpo);
                } catch (Exception e) {
                    log.error("Falha ao enviar email para {}", destinatario, e);
                }
            }
        });
    }
}
