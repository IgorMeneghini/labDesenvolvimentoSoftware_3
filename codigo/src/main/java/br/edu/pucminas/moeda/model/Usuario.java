package br.edu.pucminas.moeda.model;

import jakarta.persistence.*;

@Entity
@Table(name = "usuario", uniqueConstraints = @UniqueConstraint(columnNames = "login"))
public class Usuario {
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  private Long id;
  @Column(nullable = false, length = 100)
  private String login;
  @Column(nullable = false, name = "senha_hash")
  private String senhaHash;

  protected Usuario() {
  }

  public Usuario(String login, String senhaHash) {
    this.login = login;
    this.senhaHash = senhaHash;
  }

  public Long getId() {
    return id;
  }

  public String getLogin() {
    return login;
  }

  public void setLogin(String login) {
    this.login = login;
  }

  public String getSenhaHash() {
    return senhaHash;
  }

  public void setSenhaHash(String hash) {
    this.senhaHash = hash;
  }
}
