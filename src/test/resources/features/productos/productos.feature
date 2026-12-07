Feature: Productos de Toolshop

  Background:
    * url baseUrl

  @smoke
  Scenario: Listar productos y revisar el primero
    Given path 'products'
    When method get
    Then status 200
    And match response.data == '#array'
    And match response.data[0] contains read('classpath:schemas/producto.json')

  @smoke
  Scenario: Consultar un producto por su id
    # Primera petición: obtener un id real
    Given path 'products'
    When method get
    Then status 200
    * def id = response.data[0].id
    # Segunda petición: pedir ese producto
    Given path 'products', id
    When method get
    Then status 200
    And match response.id == id
    And match response.price == '#number'
    And match response.brand == '#object'

  @paginacion
  Scenario Outline: Paginación - página <pagina>
    Given path 'products'
    And param page = <pagina>
    When method get
    Then status 200
    And match response.current_page == <pagina>
    And match response.data == '#array'

    Examples:
      | pagina |
      | 1      |
      | 2      |

  @negativo
  Scenario Outline: Producto inexistente <id> devuelve 404
    Given path 'products', '<id>'
    When method get
    Then status 404

    Examples:
      | id                 |
      | id-inexistente-000 |
      | 99999999           |
