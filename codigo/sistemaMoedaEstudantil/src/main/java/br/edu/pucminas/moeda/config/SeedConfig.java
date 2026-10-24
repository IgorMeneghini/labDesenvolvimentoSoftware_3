package br.edu.pucminas.moeda.config;
import br.edu.pucminas.moeda.model.InstituicaoEnsino;
import br.edu.pucminas.moeda.repository.InstituicaoRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.*;
@Configuration
public class SeedConfig {
  @Bean
  CommandLineRunner seedInstituicao(InstituicaoRepository repo) {
    return args -> {
      if (repo.count() == 0)
        repo.save(new InstituicaoEnsino("PUC Minas"));
    };
  }
}
