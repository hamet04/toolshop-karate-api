@ignore
Feature: Login reutilizable

  # No es una prueba: otros .feature lo llaman con "call" para obtener el token

  Scenario: Iniciar sesión y devolver el token
    * if (!userPass) karate.fail('Falta la variable de entorno TOOLSHOP_PASS (mira el README)')
    Given url baseUrl
    And path 'users', 'login'
    And request { email: '#(userEmail)', password: '#(userPass)' }
    When method post
    Then status 200
    And match response.access_token == '#string'
    * def token = response.access_token
