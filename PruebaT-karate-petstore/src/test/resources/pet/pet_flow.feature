Feature: Flujo Completo de Mascota - Petstore API

  # Este feature cubre los 4 escenarios requeridos por el ejercicio:
  #   1. Anadir una mascota a la tienda
  #   2. Consultar la mascota ingresada por ID
  #   3. Actualizar el nombre y estatus a "sold"
  #   4. Consultar la mascota modificada por estatus

  Background:
    * url baseUrl

  Scenario: Flujo E2E - Agregar, Consultar por ID, Actualizar a vendido y Consultar por Estatus
    # PASO 1: Anadir una mascota a la tienda
    Given path '/pet'
    And request { id: 88001, name: 'FlowPet', status: 'available', photoUrls: ['http://example.com/flowpet.jpg'] }
    When method POST
    Then status 200
    And match response.id == 88001
    And match response.name == 'FlowPet'
    And match response.status == 'available'

    # PASO 2: Consultar la mascota ingresada previamente (Busqueda por ID)
    Given path '/pet/88001'
    When method GET
    Then status 200
    And match response.id == 88001
    And match response.name == 'FlowPet'

    # PASO 3: Actualizar el nombre de la mascota y el estatus a "sold"
    Given path '/pet'
    And request { id: 88001, name: 'FlowPetActualizado', status: 'sold', photoUrls: ['http://example.com/flowpet.jpg'] }
    When method PUT
    Then status 200
    And match response.id == 88001
    And match response.name == 'FlowPetActualizado'
    And match response.status == 'sold'

    # PASO 4: Consultar la mascota modificada por estatus (Busqueda por estatus = sold)
    Given path '/pet/findByStatus'
    And param status = 'sold'
    When method GET
    Then status 200
    And match response == '#array'
    And match each response contains { id: '#number', status: 'sold' }

    # LIMPIEZA: Eliminar la mascota creada
    Given path '/pet/88001'
    When method DELETE
    Then status 200