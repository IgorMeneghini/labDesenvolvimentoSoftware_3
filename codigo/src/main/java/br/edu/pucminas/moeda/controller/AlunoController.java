package br.edu.pucminas.moeda.controller;
import br.edu.pucminas.moeda.dto.*;
import br.edu.pucminas.moeda.service.AlunoService;
import jakarta.validation.Valid;
import java.util.List;
import org.springframework.http.*;
import org.springframework.web.bind.annotation.*;
@RestController
@RequestMapping("/api/alunos")
public class AlunoController {
  private final AlunoService service;
  public AlunoController(AlunoService s) {
    service = s;
  }
  @GetMapping
  public List<AlunoResponse> listar() {
    return service.listar();
  }
  @GetMapping("/{id}")
  public AlunoResponse buscar(@PathVariable Long id) {
    return service.buscar(id);
  }
  @PostMapping
  public ResponseEntity<AlunoResponse> criar(@Valid @RequestBody AlunoRequest r) {
    return ResponseEntity.status(HttpStatus.CREATED).body(service.criar(r));
  }
  @PutMapping("/{id}")
  public AlunoResponse atualizar(@PathVariable Long id, @Valid @RequestBody AlunoRequest r) {
    return service.atualizar(id, r);
  }
  @DeleteMapping("/{id}")
  @ResponseStatus(HttpStatus.NO_CONTENT)
  public void excluir(@PathVariable Long id) {
    service.excluir(id);
  }
}
