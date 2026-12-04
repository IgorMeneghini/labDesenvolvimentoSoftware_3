package br.edu.pucminas.moeda.model;

import java.time.LocalDate;

/** Semestre letivo usado no crédito de moedas dos professores (janeiro a junho = 1; julho a dezembro = 2). */
public record PeriodoLetivo(int ano, int semestre) {

    public static PeriodoLetivo de(LocalDate data) {
        return new PeriodoLetivo(data.getYear(), data.getMonthValue() <= 6 ? 1 : 2);
    }

    public static PeriodoLetivo atual() {
        return de(LocalDate.now());
    }

    /** Identificador gravado em recarga_semestre.periodo, por exemplo "2026-2". */
    public String codigo() {
        return ano + "-" + semestre;
    }
}
