package br.edu.pucminas.moeda.service;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;

import br.edu.pucminas.moeda.dto.NovoProfessorRequest;
import br.edu.pucminas.moeda.dto.VinculoRequest;
import org.junit.jupiter.api.Test;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.server.ResponseStatusException;

class ProfessorEVinculoServiceTest {

    private final JdbcTemplate jdbc = mock(JdbcTemplate.class);
    private final ProfessorService professores = new ProfessorService(jdbc, mock(PasswordEncoder.class));
    private final VinculoService vinculos = new VinculoService(jdbc, professores);

    @Test
    void cadastroComDadosInvalidosNaoTocaNoBanco() {
        var semNome = new NovoProfessorRequest(" ", "39053344705", "D", 1L, "p", "abc12345");
        var cpfCurto = new NovoProfessorRequest("P", "123", "D", 1L, "p", "abc12345");
        var senhaCurta = new NovoProfessorRequest("P", "39053344705", "D", 1L, "p", "123");

        for (var invalido : new NovoProfessorRequest[] {semNome, cpfCurto, senhaCurta}) {
            var erro = assertThrows(ResponseStatusException.class, () -> professores.cadastrar(invalido));
            assertEquals(HttpStatus.BAD_REQUEST, erro.getStatusCode());
        }
        verifyNoInteractions(jdbc);
    }

    @Test
    void professorInexistenteGera404() {
        when(jdbc.queryForObject(anyString(), eq(Integer.class), eq(9L))).thenReturn(0);

        var erro = assertThrows(ResponseStatusException.class, () -> vinculos.alunos(9L));

        assertEquals(HttpStatus.NOT_FOUND, erro.getStatusCode());
        assertEquals("Professor não encontrado", erro.getReason());
    }

    @Test
    void turmaComMaisDe100CaracteresERecusada() {
        var erro = assertThrows(ResponseStatusException.class,
                () -> vinculos.atualizarTurma(1L, 2L, new VinculoRequest(null, "x".repeat(101))));

        assertEquals("Turma deve ter até 100 caracteres", erro.getReason());
        verifyNoInteractions(jdbc);
    }

    @Test
    void turmaEGravadaSemEspacosNasPontas() {
        when(jdbc.update(anyString(), eq("T1"), eq(1L), eq(2L))).thenReturn(1);

        vinculos.atualizarTurma(1L, 2L, new VinculoRequest(null, "  T1  "));

        verify(jdbc).update(anyString(), eq("T1"), eq(1L), eq(2L));
    }
}
