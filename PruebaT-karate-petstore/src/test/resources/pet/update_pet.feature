Feature: Update Pet in Petstore

  Background:
    * url baseUrl

  Scenario: Update existing pet name and status
    Given path '/pet'
    And request { id: 1, name: 'Doggie Updated', status: 'sold', photoUrls: [] }
    When method PUT
    Then status 200
    And match response.name == 'Doggie Updated'
    And match response.status == 'sold'

  Scenario: Update pet status to pending
    Given path '/pet'
    And request { id: 2, name: 'Kitty', status: 'pending', photoUrls: [] }
    When method PUT
    Then status 200
    And match response.status == 'pending'
    And match response.id == '#number'

  Scenario: Update pet and verify response has required fields
      Given path '/pet'
      And request { id: 3, name: 'Buddy', status: 'available', photoUrls: [] }
      When method PUT
      Then status 200
      And match response contains { id: '#number', name: '#string', photoUrls: '#array' }