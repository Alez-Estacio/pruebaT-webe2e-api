Feature: Add Pet to Petstore

  Background:
    * url baseUrl

  Scenario: Add a new pet successfully
    Given path '/pet'
    And request read('../data/pets.json')
    When method POST
    Then status 200
    And match response.name == 'Doggie'
    And match response.status == 'available'

  Scenario: Add pet and verify ID is generated
    Given path '/pet'
    And request { id: 0, name: 'Kitty', status: 'pending' }
    When method POST
    Then status 200
    And match response.id == '#number'
    And match response.name == 'Kitty'

    Scenario: Add pet with status pending
        Given path '/pet'
        And request { id: 77001, name: 'PendingPet', status: 'pending', photoUrls: [] }
        When method POST
        Then status 200
        And match response.status == 'pending'
        And match response.name == 'PendingPet'

      Scenario: Add pet with status sold
        Given path '/pet'
        And request { id: 77002, name: 'SoldPet', status: 'sold', photoUrls: [] }
        When method POST
        Then status 200
        And match response.status == 'sold'
        And match response.id == 77002