package toolshop;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

// Punto de entrada: Maven ejecuta esta clase y ella le pide a Karate que corra los .feature
class ToolshopTest {

    @Test
    void ejecutarSuite() {
        // Busca todos los .feature dentro de src/test/resources/features
        // parallel(1) = uno por uno; sube el número para correr en paralelo
        Results resultados = Runner.path("classpath:features").parallel(1);
        // Si algún escenario falló, el test de Maven falla y muestra el motivo
        assertEquals(0, resultados.getFailCount(), resultados.getErrorMessages());
    }
}
