package br.edu.pucminas.moeda.controller;

import br.edu.pucminas.moeda.dto.InstituicaoResponse;
import br.edu.pucminas.moeda.repository.InstituicaoRepository;
import java.util.List;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/instituicoes")
public class InstituicaoController {
  private final InstituicaoRepository repository;

  public InstituicaoController(InstituicaoRepository r) {
    repository = r;
  }

  @GetMapping
  public List<InstituicaoResponse> listar() {
    return repository.findAll()
        .stream()
        .map(i -> new InstituicaoResponse(i.getId(), i.getNome()))
        .toList();
  }
}
