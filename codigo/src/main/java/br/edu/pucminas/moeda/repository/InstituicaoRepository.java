package br.edu.pucminas.moeda.repository;

import br.edu.pucminas.moeda.model.InstituicaoEnsino;
import org.springframework.data.jpa.repository.JpaRepository;

public interface InstituicaoRepository extends JpaRepository<InstituicaoEnsino, Long> {
}
