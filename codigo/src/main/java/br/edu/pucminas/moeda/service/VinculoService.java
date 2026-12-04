package br.edu.pucminas.moeda.service;

import br.edu.pucminas.moeda.dto.ObservacaoRequest;
import br.edu.pucminas.moeda.dto.VinculoRequest;
import java.util.List;
import java.util.Map;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

/** Vínculos entre professores e alunos: turma e observações. */
@Service
public class VinculoService {
  private final JdbcTemplate jdbc;
  private final ProfessorService professores;

  public VinculoService(JdbcTemplate jdbc, ProfessorService professores) {
    this.jdbc = jdbc;
    this.professores = professores;
  }

  public List<Map<String, Object>> alunos(Long idProfessor) {
    professores.exigirExistente(idProfessor);
    return jdbc.queryForList("""
        SELECT a.id_usuario AS id, a.nome, a.curso, pa.turma,
               i.nome AS instituicao, COALESCE(c.saldo,0) AS saldo,
               COALESCE(o.observacao,'') AS observacao
        FROM professor_aluno pa
        JOIN aluno a ON a.id_usuario=pa.id_aluno
        JOIN instituicao_ensino i ON i.id=a.id_instituicao
        LEFT JOIN conta_moedas c ON c.id_usuario=a.id_usuario
        LEFT JOIN professor_aluno_observacao o ON o.id_professor=pa.id_professor AND o.id_aluno=a.id_usuario
        WHERE pa.id_professor=? ORDER BY a.nome
        """, idProfessor);
  }

  public List<Map<String, Object>> disponiveis(Long idProfessor) {
    professores.exigirExistente(idProfessor);
    return jdbc.queryForList("""
        SELECT a.id_usuario AS id, a.nome, a.curso, i.nome AS instituicao
        FROM aluno a JOIN instituicao_ensino i ON i.id=a.id_instituicao
        WHERE NOT EXISTS (SELECT 1 FROM professor_aluno pa WHERE pa.id_professor=? AND pa.id_aluno=a.id_usuario)
        ORDER BY a.nome
        """, idProfessor);
  }

  @Transactional
  public void vincular(Long idProfessor, VinculoRequest request) {
    professores.exigirExistente(idProfessor);
    if (request.alunoId() == null)
      throw requisicaoInvalida("Selecione um aluno");
    Integer n = jdbc.queryForObject("SELECT COUNT(*) FROM aluno WHERE id_usuario=?", Integer.class, request.alunoId());
    if (n == null || n == 0)
      throw requisicaoInvalida("Aluno não encontrado");
    String turma = normalizarTurma(request.turma());
    jdbc.update("INSERT INTO professor_aluno(id_professor,id_aluno,turma) VALUES(?,?,?)", idProfessor,
        request.alunoId(), turma);
  }

  public void atualizarTurma(Long idProfessor, Long idAluno, VinculoRequest request) {
    String turma = normalizarTurma(request.turma());
    if (jdbc.update("UPDATE professor_aluno SET turma=? WHERE id_professor=? AND id_aluno=?", turma, idProfessor,
        idAluno) == 0)
      throw vinculoNaoEncontrado();
  }

  @Transactional
  public void desvincular(Long idProfessor, Long idAluno) {
    jdbc.update("DELETE FROM professor_aluno_observacao WHERE id_professor=? AND id_aluno=?", idProfessor, idAluno);
    if (jdbc.update("DELETE FROM professor_aluno WHERE id_professor=? AND id_aluno=?", idProfessor, idAluno) == 0)
      throw vinculoNaoEncontrado();
  }

  public void salvarObservacao(Long idProfessor, Long idAluno, ObservacaoRequest request) {
    Integer count = jdbc.queryForObject("""
        SELECT COUNT(*) FROM professor_aluno WHERE id_professor = ? AND id_aluno = ?
        """, Integer.class, idProfessor, idAluno);
    if (count == null || count == 0)
      throw requisicaoInvalida("Aluno não está vinculado ao professor");
    String note = request.observacao() == null ? "" : request.observacao().trim();
    if (note.length() > 1000)
      throw requisicaoInvalida("Máximo de 1000 caracteres");
    jdbc.update("""
        INSERT INTO professor_aluno_observacao (id_professor, id_aluno, observacao)
        VALUES (?, ?, ?) ON DUPLICATE KEY UPDATE observacao = VALUES(observacao)
        """, idProfessor, idAluno, note);
  }

  private String normalizarTurma(String valor) {
    String turma = valor == null ? null : valor.trim();
    if (turma != null && turma.length() > 100)
      throw requisicaoInvalida("Turma deve ter até 100 caracteres");
    return turma;
  }

  private ResponseStatusException requisicaoInvalida(String mensagem) {
    return new ResponseStatusException(HttpStatus.BAD_REQUEST, mensagem);
  }

  private ResponseStatusException vinculoNaoEncontrado() {
    return new ResponseStatusException(HttpStatus.NOT_FOUND, "Vínculo não encontrado");
  }
}
