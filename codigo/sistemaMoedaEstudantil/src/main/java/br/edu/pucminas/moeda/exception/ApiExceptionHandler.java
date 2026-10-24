package br.edu.pucminas.moeda.exception;
import java.util.*;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.*;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.*;
@RestControllerAdvice
public class ApiExceptionHandler {
  @ExceptionHandler(ResourceNotFoundException.class)
  public ResponseEntity<?> notFound(ResourceNotFoundException e) {
    return ResponseEntity.status(404).body(Map.of("erro", e.getMessage()));
  }
  @ExceptionHandler({IllegalArgumentException.class, DataIntegrityViolationException.class})
  public ResponseEntity<?> badRequest(Exception e) {
    return ResponseEntity.badRequest().body(Map.of("erro",
        e instanceof DataIntegrityViolationException ? "Conflito de dados ou registro em uso"
                                                     : e.getMessage()));
  }
  @ExceptionHandler(MethodArgumentNotValidException.class)
  public ResponseEntity<?> validation(MethodArgumentNotValidException e) {
    Map<String, String> fields = new LinkedHashMap<>();
    e.getBindingResult().getFieldErrors().forEach(
        x -> fields.putIfAbsent(x.getField(), x.getDefaultMessage()));
    return ResponseEntity.badRequest().body(
        Map.of("erro", "Revise os campos destacados.", "campos", fields));
  }
}
