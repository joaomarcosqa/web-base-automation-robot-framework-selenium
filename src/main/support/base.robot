*** Comments ***
Documentation
... Suite with base system features
... Resources used in all scenarios

*** Settings ***
Resource   commom-resources.robot

*** Variables ***
${loginVariable}       xpath=//input[@id="email"]
${RegisterVariable}    xpath=//input[@id="register"]
${EmailTextField}
${PasswordTextfield}
${Submit}
${MainUser}
${MainUSerPassword}

*** Keywords ***
Fill in Login
    [Arguments]    ${email}    ${password}
    Wait Until Element Is Visible    ${EmailTextField}    timeout=30
    Input Text    ${EmailTextField}    ${email}
    Input Text    ${PasswordTextfield}    ${password}
    Click Element    ${Submit}

Fill in Registration
    [Arguments]    ${firstNameTextField}    ${firstName}    ${lastNameTextField}    ${lastName}    ${emailTextField}    ${email}    ${passwordTextField}    ${password}    ${registerButton}
    Wait Until Element Is Visible    ${firstNameTextField}    timeout=30
    Input Text    ${firstNameTextField}    ${firstName}
    Input Text    ${lastNameTextField}     ${lastName}
    Input Text    ${emailTextField}        ${email}
    Input Text    ${passwordTextField}     ${password}
    Click Element    ${registerButton}

Validate and Fill Text
    [Arguments]    ${selector}    ${text}
    Wait Until Element Is Visible    ${selector}    timeout=30
    Input Text    ${selector}    ${text}
    Capture Screenshot

Validate Element
    [Arguments]    ${selector}
    Wait Until Element Is Visible    ${selector}    timeout=30

Validate and Click
    [Arguments]    ${selector}
    Wait Until Element Is Visible    ${selector}    timeout=30
    Click Element    ${selector}
    Capture Screenshot

Validate Text on Screen
    [Arguments]    ${selector}    ${text}
    ${get_text}=    Get Text    ${selector}
    Should Contain    ${get_text}    ${text}

Validate And Select
    [Arguments]    ${Selector}    ${Text}
    Wait Until Element Is Visible    ${Selector}
    Select From List By Label    ${Selector}    ${Text}

Select ${Type} Of Step
    IF    '${Type}' == 'Single'
        Validate and Click    ${Selector}
    ELSE IF    '${Type}' == 'Multiple'
        Validate Element    ${Selector}
        Validate Element    ${Selector}
    ELSE
        Fail    Invalid Type: ${Type}
    END
