# karate-toolshop

Proyecto de ejemplo de la Sesión 30 (QA Automatizador, Tecsup Virtual): pruebas de la API de
[Toolshop](https://api.practicesoftwaretesting.com) con **Karate 1.5.2** y **Java 17+**.

## Antes de empezar

Sigue el *Manual de instalación* para tener instalados JDK 17, Maven y VS Code.
Comprueba que funcionan:

```
java -version
mvn -version
```

## Contraseña (nunca se escribe en el proyecto)

El usuario de pruebas es `customer3@practicesoftwaretesting.com`. Su contraseña se lee de la variable de
entorno `TOOLSHOP_PASS`. Defínela **solo en tu terminal**, antes de ejecutar:

- Windows (PowerShell): `$env:TOOLSHOP_PASS = "la-contraseña"`
- Mac / Linux: `export TOOLSHOP_PASS="la-contraseña"`

La variable vale solo mientras esa terminal siga abierta.

## Ejecutar

```
mvn test                                           # todas las pruebas
mvn test "-Dkarate.options=--tags @smoke"          # solo las etiquetadas @smoke
mvn test "-Dkarate.options=--tags ~@negativo"      # todas menos las @negativo
```

(En PowerShell el parámetro `-D` va entre comillas completas, como arriba.)

El reporte se genera en `target/karate-reports/karate-summary.html` (ábrelo en el navegador).

## Estructura

```
pom.xml                                   dependencias (Karate) y plugins
src/test/java/toolshop/ToolshopTest.java  ejecuta los .feature con Maven
src/test/java/toolshop/util/MascaraLog.java  oculta token y contraseña en consola y reporte
src/test/resources/
  karate-config.js                        baseUrl, usuario y tiempos de espera
  logback-test.xml                        nivel de detalle de la consola
  common/login.feature                    login reutilizable (lo llaman otros .feature)
  schemas/                                esquemas de marca y producto
  features/
    marcas/ productos/ auth/ usuarios/    las pruebas, una carpeta por recurso
```

## Etiquetas

`@smoke` revisión rápida · `@negativo` casos que deben fallar con 401/404 · `@esquema` valida la forma de la respuesta · `@paginacion` usa `Scenario Outline`.

## Reglas del proyecto

- Solo peticiones de lectura (GET) y el login; Toolshop es un entorno compartido.
- Ningún token ni contraseña se sube al repositorio.
