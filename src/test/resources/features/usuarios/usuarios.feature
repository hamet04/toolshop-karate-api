Feature: Perfil del usuario

  Background:
    # callonce: el login se hace una sola vez y se reutiliza en todos los escenarios de este archivo
    * def sesion = callonce read('classpath:common/login.feature')
    * def token = sesion.token
    * url baseUrl
    # Agrega este encabezado a todas las peticiones siguientes
    * configure headers = { Authorization: '#("Bearer " + token)' }

  @smoke
  Scenario: Ver mi perfil
    Given path 'users', 'me'
    When method get
    Then status 200
    And match response.email == userEmail
    And match response contains { id: '#notnull', first_name: '#string', last_name: '#string' }
