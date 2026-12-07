Feature: Inicio de sesión

  @smoke
  Scenario: Login correcto devuelve un token
    # call ejecuta otro .feature; lo que ese archivo define con "def" queda en "resultado"
    * def resultado = call read('classpath:common/login.feature')
    * match resultado.token == '#string'
    * match resultado.token == '#regex .{20,}'

  @negativo
  Scenario: Consultar el perfil sin token devuelve 401
    Given url baseUrl
    And path 'users', 'me'
    When method get
    Then status 401
