package br.edu.pucminas.moeda.service;
import br.edu.pucminas.moeda.dto.*;
import br.edu.pucminas.moeda.exception.ResourceNotFoundException;
import br.edu.pucminas.moeda.model.*;
import br.edu.pucminas.moeda.repository.*;
import java.util.List;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
@Service
public class AlunoService {
  private final AlunoRepository alunos;
  private final UsuarioRepository usuarios;
  private final InstituicaoRepository instituicoes;
  private final ContaMoedasRepository contas;
  private final BCryptPasswordEncoder encoder;
  public AlunoService(AlunoRepository a, UsuarioRepository u, InstituicaoRepository i,
      ContaMoedasRepository c, BCryptPasswordEncoder e) {
    alunos = a;
    usuarios = u;
    instituicoes = i;
    contas = c;
    encoder = e;
  }
  @Transactional(readOnly = true)
  public List<AlunoResponse> listar() {
    return alunos.findAll().stream().map(this::response).toList();
  }
  @Transactional(readOnly = true)
  public AlunoResponse buscar(Long id) {
    return response(obter(id));
  }
  @Transactional
  public AlunoResponse criar(AlunoRequest r) {
    validar(r, null, true);
    Usuario u = usuarios.save(new Usuario(r.login().trim(), encoder.encode(r.senha())));
    Aluno a = new Aluno();
    a.setUsuario(u);
    preencher(a, r);
    a = alunos.save(a);
    ContaMoedas c = new ContaMoedas();
    c.setUsuario(u);
    contas.save(c);
    return response(a);
  }
  @Transactional
  public AlunoResponse atualizar(Long id, AlunoRequest r) {
    Aluno a = obter(id);
    validar(r, id, false);
    preencher(a, r);
    Usuario u = a.getUsuario();
    u.setLogin(r.login().trim());
    if (r.senha() != null && !r.senha().isBlank())
      u.setSenhaHash(encoder.encode(r.senha()));
    return response(alunos.save(a));
  }
  @Transactional
  public void excluir(Long id) {
    Aluno a = obter(id);
    Usuario u = a.getUsuario();
    contas.findByUsuarioId(id).ifPresent(contas::delete);
    alunos.delete(a);
    alunos.flush();
    usuarios.delete(u);
  }
  private void validar(AlunoRequest r, Long id, boolean novo) {
    if (novo && (r.senha() == null || r.senha().isBlank()))
      throw new IllegalArgumentException("senha: Informe a senha");
    if (r.senha() != null && !r.senha().isBlank() && r.senha().length() < 6)
      throw new IllegalArgumentException("senha: Use pelo menos 6 caracteres");
    String cpf = normalizarCpf(r.cpf());
    if (cpf.length() != 11)
      throw new IllegalArgumentException("cpf: CPF deve conter 11 dígitos");
    if (alunos.existsByCpf(cpf) && (novo || alunos.existsByCpfAndIdNot(cpf, id)))
      throw new IllegalArgumentException("cpf: CPF já cadastrado");
    if (usuarios.existsByLogin(r.login().trim())
        && (novo || !obter(id).getUsuario().getLogin().equals(r.login().trim())))
      throw new IllegalArgumentException("login: Login já cadastrado");
  }
  private String normalizarCpf(String cpf) {
    return cpf == null ? "" : cpf.replaceAll("\\D", "");
  }

  private void preencher(Aluno a, AlunoRequest r) {
    a.setNome(r.nome());
    a.setEmail(r.email());
    a.setCpf(normalizarCpf(r.cpf()));
    a.setRg(r.rg());
    a.setEndereco(r.endereco());
    a.setCurso(r.curso());
    a.setInstituicao(
        instituicoes.findById(r.instituicaoId())
            .orElseThrow(() -> new ResourceNotFoundException("Instituição não encontrada")));
  }
  private Aluno obter(Long id) {
    return alunos.findById(id).orElseThrow(
        () -> new ResourceNotFoundException("Aluno não encontrado"));
  }
  private AlunoResponse response(Aluno a) {
    return new AlunoResponse(a.getId(), a.getNome(), a.getEmail(), a.getCpf(), a.getRg(),
        a.getEndereco(), a.getCurso(), a.getInstituicao().getId(), a.getInstituicao().getNome(),
        a.getUsuario().getLogin());
  }
}
