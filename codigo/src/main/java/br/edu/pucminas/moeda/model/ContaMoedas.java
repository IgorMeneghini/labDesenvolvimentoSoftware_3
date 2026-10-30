package br.edu.pucminas.moeda.model;

import jakarta.persistence.*;

@Entity
@Table(name = "conta_moedas")
public class ContaMoedas {
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  private Long id;
  @OneToOne(optional = false)
  @JoinColumn(name = "id_usuario", unique = true)
  private Usuario usuario;
  @Column(nullable = false)
  private Integer saldo = 0;

  public Long getId() {
    return id;
  }

  public Usuario getUsuario() {
    return usuario;
  }

  public void setUsuario(Usuario x) {
    usuario = x;
  }

  public Integer getSaldo() {
    return saldo;
  }
}
