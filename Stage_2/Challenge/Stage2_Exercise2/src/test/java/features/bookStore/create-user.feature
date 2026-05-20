Feature: creación de Usuario y generación de token

  Background:
    * url baseUrl
    * def payload = read('classpath:data/user-data.json')
    * def DataGenerator = Java.type('utils.utils')
    * def userName = DataGenerator.generarUsername()
    * def password = DataGenerator.generarPassword()

  @create
  Scenario: CP-1 — Crear usuario exitosamente y generación de Token
    Given path '/Account/v1/User'
    * set payload.userName = userName
    * set payload.password = password
    * request payload
    * print payload
    When method post
    Then status 201
    * def userId = response.userID
    * print userId

    Given path '/Account/v1/GenerateToken'
    * request payload
    * print payload
    When method post
    Then status 200
    And match response.token != null
    * def token =  response.token
    * print token