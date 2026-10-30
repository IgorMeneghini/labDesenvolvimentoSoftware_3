package br.edu.pucminas.moeda.model;

import jakarta.persistence.*;

@Entity
@Table(name = "instituicao_ensino")
public class InstituicaoEnsino {
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  private Long id;
  @Column(nullable = false, unique = true)
  private String nome;

  protected InstituicaoEnsino() {
  }

  public InstituicaoEnsino(String nome) {
    this.nome = nome;
  }

  public Long getId() {
    return id;
  }

  public String getNome() {
    return nome;
  }
}
