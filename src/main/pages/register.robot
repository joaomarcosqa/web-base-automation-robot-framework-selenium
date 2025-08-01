*** Comments ***
Documentation
... Suite with system register resources

*** Settings ***
Resource         ../support/base.robot

*** Variables ***
${registerVariable}     xpath=//input[@id="register"]  # ajuste conforme seu formulário real

*** Keywords ***
Given im on the site
    Go To    ${Dev}  # ou outro ambiente, dependendo do contexto

When accessing the website login page
    Wait Until Element Is Visible    xpath=//input[@id="email"]    timeout=30
    Click Element                    xpath=//a[contains(@href,"login")]
    Wait Until Element Is Visible    xpath=//input[@id="email"]

Then i must login successfully
    Input Text     xpath=//input[@id="email"]         usuario@exemplo.com
    Input Text     xpath=//input[@id="password"]      senha123
    Wait Until Element Is Visible    xpath=//button[@type="submit"]
    Click Element   xpath=//button[@type="submit"]
    Wait Until Page Contains    Bem-vindo
