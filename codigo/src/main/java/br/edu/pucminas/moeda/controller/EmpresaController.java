package br.edu.pucminas.moeda.controller;

import br.edu.pucminas.moeda.dto.*;
import br.edu.pucminas.moeda.service.EmpresaService;
import jakarta.validation.Valid;
import java.util.List;
import org.springframework.http.*;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/empresas")
public class EmpresaController {
  private final EmpresaService service;

  public EmpresaController(EmpresaService s) {
    service = s;
  }

  @GetMapping
  public List<EmpresaResponse> listar() {
    return service.listar();
  }

  @GetMapping("/{id}")
  public EmpresaResponse buscar(@PathVariable Long id) {
    return service.buscar(id);
  }

  @PostMapping
  public ResponseEntity<EmpresaResponse> criar(@Valid @RequestBody EmpresaRequest r) {
    return ResponseEntity.status(HttpStatus.CREATED).body(service.criar(r));
  }

  @PutMapping("/{id}")
  public EmpresaResponse atualizar(@PathVariable Long id, @Valid @RequestBody EmpresaRequest r) {
    return service.atualizar(id, r);
  }

  @DeleteMapping("/{id}")
  @ResponseStatus(HttpStatus.NO_CONTENT)
  public void excluir(@PathVariable Long id) {
    service.excluir(id);
  }
}
