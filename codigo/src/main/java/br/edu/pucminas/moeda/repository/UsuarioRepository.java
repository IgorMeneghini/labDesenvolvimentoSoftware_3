package br.edu.pucminas.moeda.repository;

import br.edu.pucminas.moeda.model.Usuario;
import org.springframework.data.jpa.repository.JpaRepository;

public interface UsuarioRepository extends JpaRepository<Usuario, Long> {
  boolean existsByLogin(String login);
}
