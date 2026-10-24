package br.edu.pucminas.moeda.model;
import jakarta.persistence.*;
@Entity @Table(name="aluno",uniqueConstraints=@UniqueConstraint(columnNames="cpf")) public class Aluno {
 @Id private Long id;
 @OneToOne(optional=false,fetch=FetchType.LAZY) @MapsId @JoinColumn(name="id_usuario") private Usuario usuario;
 @ManyToOne(optional=false,fetch=FetchType.LAZY) @JoinColumn(name="id_instituicao") private InstituicaoEnsino instituicao;
 @Column(nullable=false) private String nome;
 @Column(nullable=false) private String email;
 @Column(nullable=false,length=11) private String cpf;
 @Column(nullable=false) private String rg;
 @Column(nullable=false) private String endereco;
 @Column(nullable=false) private String curso;
 public Long getId(){return id;} public Usuario getUsuario(){return usuario;} public void setUsuario(Usuario x){usuario=x;}
 public InstituicaoEnsino getInstituicao(){return instituicao;} public void setInstituicao(InstituicaoEnsino x){instituicao=x;}
 public String getNome(){return nome;} public void setNome(String x){nome=x;}
 public String getEmail(){return email;} public void setEmail(String x){email=x;}
 public String getCpf(){return cpf;} public void setCpf(String x){cpf=x;}
 public String getRg(){return rg;} public void setRg(String x){rg=x;}
 public String getEndereco(){return endereco;} public void setEndereco(String x){endereco=x;}
 public String getCurso(){return curso;} public void setCurso(String x){curso=x;}
}
package br.edu.pucminas.moeda.model;
import jakarta.persistence.*;
@Entity
@Table(name = "aluno", uniqueConstraints = @UniqueConstraint(columnNames = "cpf"))
public class Aluno {
  @Id private Long id;
  @OneToOne(optional = false, fetch = FetchType.LAZY)
  @MapsId
  @JoinColumn(name = "id_usuario")
  private Usuario usuario;
  @ManyToOne(optional = false, fetch = FetchType.LAZY)
  @JoinColumn(name = "id_instituicao")
  private InstituicaoEnsino instituicao;
  @Column(nullable = false) private String nome;
  @Column(nullable = false) private String email;
  @Column(nullable = false, length = 11) private String cpf;
  @Column(nullable = false) private String rg;
  @Column(nullable = false) private String endereco;
  @Column(nullable = false) private String curso;
  public Long getId() {
    return id;
  }
  public Usuario getUsuario() {
    return usuario;
  }
  public void setUsuario(Usuario x) {
    usuario = x;
  }
  public InstituicaoEnsino getInstituicao() {
    return instituicao;
  }
  public void setInstituicao(InstituicaoEnsino x) {
    instituicao = x;
  }
  public String getNome() {
    return nome;
  }
  public void setNome(String x) {
    nome = x;
  }
  public String getEmail() {
    return email;
  }
  public void setEmail(String x) {
    email = x;
  }
  public String getCpf() {
    return cpf;
  }
  public void setCpf(String x) {
    cpf = x;
  }
  public String getRg() {
    return rg;
  }
  public void setRg(String x) {
    rg = x;
  }
  public String getEndereco() {
    return endereco;
  }
  public void setEndereco(String x) {
    endereco = x;
  }
  public String getCurso() {
    return curso;
  }
  public void setCurso(String x) {
    curso = x;
  }
}
