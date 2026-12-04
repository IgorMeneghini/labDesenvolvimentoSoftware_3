package br.edu.pucminas.moeda.service;

import br.edu.pucminas.moeda.dto.NovoProfessorRequest;
import java.sql.Statement;
import java.util.List;
import java.util.Map;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

/** Cadastro e consulta de professores. */
@Service
public class ProfessorService {
  private final JdbcTemplate jdbc;
  private final PasswordEncoder encoder;

  public ProfessorService(JdbcTemplate jdbc, PasswordEncoder encoder) {
    this.jdbc = jdbc;
    this.encoder = encoder;
  }

  @Transactional
  public void cadastrar(NovoProfessorRequest p) {
    validarDados(p);
    long id = criarUsuario(p.login(), p.senha());
    jdbc.update("INSERT INTO professor(id_usuario,id_instituicao,nome,cpf,departamento) VALUES(?,?,?,?,?)", id,
        p.instituicaoId(), p.nome(), p.cpf(), p.departamento());
    registrarCreditoInicial(id);
  }

  public List<Map<String, Object>> listar() {
    return jdbc.queryForList(
        """
            SELECT p.id_usuario AS id, p.nome, p.cpf, p.departamento,
                   i.nome AS instituicao, u.login, COALESCE(c.saldo, 0) AS saldo,
                   (SELECT COUNT(DISTINCT m.id_destino) FROM movimentacao_moedas m WHERE m.id_origem=p.id_usuario AND m.tipo='TRANSFERENCIA') AS alunos_contemplados
            FROM professor p
            JOIN usuario u ON u.id = p.id_usuario
            JOIN instituicao_ensino i ON i.id = p.id_instituicao
            LEFT JOIN conta_moedas c ON c.id_usuario = p.id_usuario
            ORDER BY p.nome
            """);
  }

  public List<Map<String, Object>> transferencias(Long id) {
    return jdbc.queryForList("""
        SELECT a.nome AS aluno, m.quantidade, m.motivo, m.criado_em
        FROM movimentacao_moedas m JOIN aluno a ON a.id_usuario=m.id_destino
        WHERE m.id_origem=? AND m.tipo='TRANSFERENCIA' ORDER BY m.id DESC
        """, id);
  }

  /** Lança 404 se não houver professor com o id informado. */
  public void exigirExistente(Long id) {
    Integer n = jdbc.queryForObject("SELECT COUNT(*) FROM professor WHERE id_usuario=?", Integer.class, id);
    if (n == null || n == 0)
      throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Professor não encontrado");
  }

  private void validarDados(NovoProfessorRequest p) {
    if (p.nome() == null || p.nome().isBlank() || p.cpf() == null || !p.cpf().matches("\\d{11}")
        || p.departamento() == null || p.departamento().isBlank() || p.instituicaoId() == null || p.login() == null
        || p.login().isBlank() || p.senha() == null || p.senha().length() < 6)
      throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
          "Preencha os dados do professor e senha de no mínimo 6 caracteres");
  }

  private long criarUsuario(String login, String senha) {
    KeyHolder key = new GeneratedKeyHolder();
    jdbc.update(conn -> {
      var stmt = conn.prepareStatement("INSERT INTO usuario(login,senha_hash) VALUES(?,?)",
          Statement.RETURN_GENERATED_KEYS);
      stmt.setString(1, login);
      stmt.setString(2, encoder.encode(senha));
      return stmt;
    }, key);
    return key.getKey().longValue();
  }

  private void registrarCreditoInicial(long id) {
    jdbc.update("INSERT INTO conta_moedas(id_usuario,saldo) VALUES(?,1000)", id);
    String periodo = java.time.Year.now().getValue() + "-"
        + (java.time.LocalDate.now().getMonthValue() <= 6 ? "1" : "2");
    jdbc.update("INSERT INTO recarga_semestre(id_professor,periodo,quantidade) VALUES(?,?,1000)", id, periodo);
    jdbc.update("INSERT INTO movimentacao_moedas(id_destino,tipo,quantidade,motivo) VALUES(?,'RECARGA',1000,?)", id,
        "Crédito inicial " + periodo);
  }
}
