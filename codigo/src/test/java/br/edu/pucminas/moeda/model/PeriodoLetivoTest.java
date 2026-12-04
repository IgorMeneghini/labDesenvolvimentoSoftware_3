package br.edu.pucminas.moeda.model;

import static org.junit.jupiter.api.Assertions.assertEquals;

import java.time.LocalDate;
import org.junit.jupiter.api.Test;

class PeriodoLetivoTest {

    private static String codigoDe(int mes, int dia) {
        return PeriodoLetivo.de(LocalDate.of(2026, mes, dia)).codigo();
    }

    @Test
    void primeiroSemestreVaiDeJaneiroAJunho() {
        assertEquals("2026-1", codigoDe(1, 1));
        assertEquals("2026-1", codigoDe(6, 30));
    }

    @Test
    void segundoSemestreVaiDeJulhoADezembro() {
        assertEquals("2026-2", codigoDe(7, 1));
        assertEquals("2026-2", codigoDe(12, 31));
    }
}
