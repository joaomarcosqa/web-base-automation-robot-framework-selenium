*** Comments ***
Documentation
...Suite with registration tests

*** Settings ***
Resource         ../main/support/commom-resources.robot
Resource         ../main/pages/login.robot

Test Setup       Open Website
Test Teardown    Close Website

*** Test Cases ***
Test Case 002: Validar cadastro com sucesso
    Given im on the site
    When accessing the website login page
    Then i must login successfully
