package br.edu.pucminas.moeda.repository;

import br.edu.pucminas.moeda.model.Aluno;
import org.springframework.data.jpa.repository.JpaRepository;

public interface AlunoRepository extends JpaRepository<Aluno, Long> {
  boolean existsByCpf(String cpf);

  boolean existsByCpfAndIdNot(String cpf, Long id);
}
