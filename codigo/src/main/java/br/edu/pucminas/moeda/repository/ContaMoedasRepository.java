package br.edu.pucminas.moeda.repository;

import br.edu.pucminas.moeda.model.ContaMoedas;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ContaMoedasRepository extends JpaRepository<ContaMoedas, Long> {
  Optional<ContaMoedas> findByUsuarioId(Long usuarioId);
}
