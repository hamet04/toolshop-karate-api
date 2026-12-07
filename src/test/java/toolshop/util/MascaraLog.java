package toolshop.util;

import com.intuit.karate.http.HttpLogModifier;

// Oculta datos sensibles en la consola y en el reporte HTML:
// el token del encabezado Authorization y el cuerpo del login
public class MascaraLog implements HttpLogModifier {

    @Override
    public boolean enableForUri(String uri) {
        return true; // aplica a todas las peticiones
    }

    @Override
    public String uri(String uri) {
        return uri;
    }

    @Override
    public String header(String header, String value) {
        if ("Authorization".equalsIgnoreCase(header)) {
            return "Bearer ***";
        }
        return value;
    }

    @Override
    public String request(String uri, String request) {
        // El cuerpo del login lleva la contraseña
        return uri.contains("/users/login") ? "[cuerpo oculto]" : request;
    }

    @Override
    public String response(String uri, String response) {
        // La respuesta del login trae el token
        return uri.contains("/users/login") ? "[respuesta oculta]" : response;
    }
}
