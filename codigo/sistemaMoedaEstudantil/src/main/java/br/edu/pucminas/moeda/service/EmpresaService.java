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
public class EmpresaService {
  private final EmpresaParceiraRepository empresas;
  private final UsuarioRepository usuarios;
  private final BCryptPasswordEncoder encoder;
  public EmpresaService(EmpresaParceiraRepository e, UsuarioRepository u, BCryptPasswordEncoder p) {
    empresas = e;
    usuarios = u;
    encoder = p;
  }
  @Transactional(readOnly = true)
  public List<EmpresaResponse> listar() {
    return empresas.findAll().stream().map(this::response).toList();
  }
  @Transactional(readOnly = true)
  public EmpresaResponse buscar(Long id) {
    return response(obter(id));
  }
  @Transactional
  public EmpresaResponse criar(EmpresaRequest r) {
    if (r.senha() == null || r.senha().isBlank())
      throw new IllegalArgumentException("senha: Informe a senha");
    if (r.senha() != null && !r.senha().isBlank() && r.senha().length() < 6)
      throw new IllegalArgumentException("senha: Use pelo menos 6 caracteres");
    if (usuarios.existsByLogin(r.login().trim()))
      throw new IllegalArgumentException("login: Login já cadastrado");
    Usuario u = usuarios.save(new Usuario(r.login().trim(), encoder.encode(r.senha())));
    EmpresaParceira e = new EmpresaParceira();
    e.setUsuario(u);
    e.setNome(r.nome());
    e.setEmail(r.email());
    return response(empresas.save(e));
  }
  @Transactional
  public EmpresaResponse atualizar(Long id, EmpresaRequest r) {
    EmpresaParceira e = obter(id);
    Usuario u = e.getUsuario();
    if (!u.getLogin().equals(r.login().trim()) && usuarios.existsByLogin(r.login().trim()))
      throw new IllegalArgumentException("login: Login já cadastrado");
    if (r.senha() != null && !r.senha().isBlank() && r.senha().length() < 6)
      throw new IllegalArgumentException("senha: Use pelo menos 6 caracteres");
    e.setNome(r.nome());
    e.setEmail(r.email());
    u.setLogin(r.login().trim());
    if (r.senha() != null && !r.senha().isBlank())
      u.setSenhaHash(encoder.encode(r.senha()));
    return response(empresas.save(e));
  }
  @Transactional
  public void excluir(Long id) {
    EmpresaParceira e = obter(id);
    Usuario u = e.getUsuario();
    empresas.delete(e);
    empresas.flush();
    usuarios.delete(u);
  }
  private EmpresaParceira obter(Long id) {
    return empresas.findById(id).orElseThrow(
        () -> new ResourceNotFoundException("Empresa não encontrada"));
  }
  private EmpresaResponse response(EmpresaParceira e) {
    return new EmpresaResponse(e.getId(), e.getNome(), e.getEmail(), e.getUsuario().getLogin());
  }
}
