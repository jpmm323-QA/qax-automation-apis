
Feature: Gestión de la información del usuario en DemoQA

  Background:
    * url baseUrl
    * def newUser = call read('classpath:features/bookStore/create-user.feature')
    * print newUser.token
    * header Authorization = 'Bearer ' + newUser.token

  @get
  Scenario: Obtener info del usuario con token válido
    * print newUser.userId
    Given path '/Account/v1/User/' + newUser.userId
    When method get
    Then status 200
    * match response.userId == newUser.userId
    * print response
