package br.edu.pucminas.moeda.service.email;

/** Meio pelo qual um e-mail é entregue. Cada forma de envio é uma implementação. */
public interface CanalEmail {
    void enviar(String destinatario, String assunto, String corpo);
}
