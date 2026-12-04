package br.edu.pucminas.moeda.controller;

import br.edu.pucminas.moeda.dto.NovoProfessorRequest;
import br.edu.pucminas.moeda.dto.ObservacaoRequest;
import br.edu.pucminas.moeda.dto.VinculoRequest;
import br.edu.pucminas.moeda.service.ProfessorService;
import br.edu.pucminas.moeda.service.VinculoService;
import java.util.List;
import java.util.Map;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/admin/professores")
public class ProfessorAdminController {
  private final ProfessorService professores;
  private final VinculoService vinculos;

  public ProfessorAdminController(ProfessorService professores, VinculoService vinculos) {
    this.professores = professores;
    this.vinculos = vinculos;
  }

  @PostMapping
  public void cadastrar(@RequestBody NovoProfessorRequest p) {
    professores.cadastrar(p);
  }

  @GetMapping
  public List<Map<String, Object>> listar() {
    return professores.listar();
  }

  @GetMapping("/{id}/alunos")
  public List<Map<String, Object>> alunos(@PathVariable Long id) {
    return vinculos.alunos(id);
  }

  @GetMapping("/{id}/disponiveis")
  public List<Map<String, Object>> disponiveis(@PathVariable Long id) {
    return vinculos.disponiveis(id);
  }

  @PostMapping("/{id}/alunos")
  public void vincular(@PathVariable Long id, @RequestBody VinculoRequest request) {
    vinculos.vincular(id, request);
  }

  @PutMapping("/{id}/alunos/{alunoId}/turma")
  public void atualizarTurma(@PathVariable Long id, @PathVariable Long alunoId, @RequestBody VinculoRequest request) {
    vinculos.atualizarTurma(id, alunoId, request);
  }

  @DeleteMapping("/{id}/alunos/{alunoId}")
  public void desvincular(@PathVariable Long id, @PathVariable Long alunoId) {
    vinculos.desvincular(id, alunoId);
  }

  @GetMapping("/{id}/transferencias")
  public List<Map<String, Object>> transferencias(@PathVariable Long id) {
    return professores.transferencias(id);
  }

  @PutMapping("/{id}/alunos/{alunoId}/observacao")
  public void salvarObservacao(@PathVariable Long id, @PathVariable Long alunoId,
      @RequestBody ObservacaoRequest request) {
    vinculos.salvarObservacao(id, alunoId, request);
  }
}
