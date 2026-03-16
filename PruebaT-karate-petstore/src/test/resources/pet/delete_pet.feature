Feature: Delete Pet from Petstore

  Background:
    * url baseUrl

  Scenario: Delete pet by ID
    # Primero crear
    Given path '/pet'
    And request { id: 99001, name: 'ToDelete', status: 'available' }
    When method POST
    Then status 200

    # Luego borrar
    Given path '/pet/99001'
    When method DELETE
    Then status 200

  Scenario: Delete non-existing pet
    Given path '/pet/99999999'
    When method DELETE
    Then status 404