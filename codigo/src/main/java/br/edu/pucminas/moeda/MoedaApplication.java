package br.edu.pucminas.moeda;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
@org.springframework.scheduling.annotation.EnableScheduling
public class MoedaApplication {
  public static void main(String[] args) {
    SpringApplication.run(MoedaApplication.class, args);
  }
}
