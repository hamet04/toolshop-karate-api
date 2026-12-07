Feature: Marcas de Toolshop

  Background:
    # Se ejecuta antes de cada escenario de este archivo
    * url baseUrl

  @smoke
  Scenario: Listar las marcas
    Given path 'brands'
    When method get
    Then status 200
    And match response == '#array'
    And assert response.length > 0

  @smoke @esquema
  Scenario: Cada marca cumple el esquema
    Given path 'brands'
    When method get
    Then status 200
    # "each" revisa cada elemento; "contains" permite campos adicionales
    And match each response contains read('classpath:schemas/marca.json')

  @negativo
  Scenario: La versión no va en la ruta
    # Hallazgo de la S29 hecho prueba: /v1/brands no existe
    Given path 'v1', 'brands'
    When method get
    Then status 404
