Feature: Item
  Background: congiguration
    * url 'https://todo.ly'
    * configure headers = { 'Content-Type': 'application/json','Authorization':'Basic YWFicmF2b2NAZ21haWwuY29tOjEyMzQ1' }

  Scenario: CRUD Item
    #create
    Given path '/api/items.json'
    * def bodyProject =
     """
    {
      "Content": "karate3"
    }
    """
    * request bodyProject
    When method post
    Then status 200
    * print response
    And match response.Content == 'karate3'
    * def ID_Project = response.Id
    * print "*************************** ID ***************"
    * print ID_Project

    #update
    Given path '/api/items/'+ID_Project+'.json'
    * def bodyProject =
     """
    {
      "Content": "karate3UPDATE"
    }
    """
    * request bodyProject
    When method put
    Then status 200
    * print response
    And match response.Content == 'karate3UPDATE'

    # read
    Given path '/api/items/'+ID_Project+'.json'
    When method get
    Then status 200
    * print response
    And match response.Content == 'karate3UPDATE'

    # delete
    Given path '/api/items/'+ID_Project+'.json'
    When method delete
    Then status 200
    * print response
    And match response.Content == 'karate3UPDATE'
    And match response.Deleted == true