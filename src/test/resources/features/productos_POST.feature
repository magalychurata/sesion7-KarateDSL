Feature: Gesionar productos con cabeceras dinamicas

  Background:
    * url baseURL
    * def Util = Java.type('util.Util')
    * def idAleatorio = Util.obtenerIdAleatorio()
    * def requestId = Util.generarRequestId

  @componente
  Scenario: Crear productos con cabeceras dinamicas
    Given path pathProductos
    * header request-ID = requestId
    * print requestId
    * def reqBody = read('data/requestBody_Productos.json')
    * set reqBody.id = idAleatorio
    * set reqBody.nombre = 'Lavadora de 13 kls'
    * set reqBody.precio = 1700
    And request reqBody
    When method post
    Then status 201
    * print 'Imprimiendo response', response

  @flujo
  Scenario: Crear y consultar productos
    Given path pathProductos
    * header request-ID = requestId
    * def reqBody = read('data/requestBody_Productos.json')
    * set reqBody.id = idAleatorio
    * set reqBody.nombre = 'Lavadora de 13 kls'
    * set reqBody.precio = 1700
    And request reqBody
    When method post
    Then status 201
    * print 'Imprimiendo response', response

    * eval java.lang.Thread.sleep(1000)
    Given path pathConsultaProductos
    * param id = idAleatorio
    When method get
    Then status 200
    * print 'Imprimiendo response', response

