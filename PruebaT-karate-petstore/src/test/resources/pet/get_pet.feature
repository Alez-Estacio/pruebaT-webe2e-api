Feature: Get Pet from Petstore

  Background:
    * url baseUrl

  Scenario: Get pet by valid ID using findByStatus first
    Given path '/pet/findByStatus'
    And param status = 'available'
    When method GET
    Then status 200
    And match response == '#array'
    * def petId = response[0].id
    Given path '/pet/' + petId
    When method GET
    Then status 200
    And match response.id == petId

  Scenario: Get pets by status available
    Given path '/pet/findByStatus'
    And param status = 'available'
    When method GET
    Then status 200
    And match response == '#array'
    And match each response contains { id: '#number', status: 'available' }

  Scenario: Get pets by status pending
    Given path '/pet/findByStatus'
    And param status = 'pending'
    When method GET
    Then status 200
    And match response == '#array'

  Scenario: Get pets by status sold
    Given path '/pet/findByStatus'
    And param status = 'sold'
    When method GET
    Then status 200
    And match response == '#array'

  Scenario: Get pet by non-existing ID returns 404
    Given path '/pet/9999999999999'
    When method GET
    Then status 404
    And match response.message == '#string'