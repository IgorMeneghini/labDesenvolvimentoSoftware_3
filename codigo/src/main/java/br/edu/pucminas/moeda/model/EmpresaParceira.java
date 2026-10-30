package br.edu.pucminas.moeda.model;

import jakarta.persistence.*;

@Entity
@Table(name = "empresa_parceira")
public class EmpresaParceira {
  @Id
  private Long id;
  @OneToOne(optional = false, fetch = FetchType.LAZY)
  @MapsId
  @JoinColumn(name = "id_usuario")
  private Usuario usuario;
  @Column(nullable = false)
  private String nome;
  @Column(nullable = false)
  private String email;

  public Long getId() {
    return id;
  }

  public Usuario getUsuario() {
    return usuario;
  }

  public void setUsuario(Usuario x) {
    usuario = x;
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
}
