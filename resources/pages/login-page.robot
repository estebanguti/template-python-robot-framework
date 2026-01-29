*** Settings ***
Documentation    All the page objects and keywords for the login page.
Library          SeleniumLibrary

*** Variables ***
${USERNAME_INPUT}     id:user-name
${PASSWORD_INPUT}     id:password
${LOGIN_BUTTON}    id:login-button
${ERROR_CONTAINER}    css:.error-message-container

*** Keywords ***
Login with credentials
    [Arguments]    ${username}    ${password}
    Input Text    ${USERNAME_INPUT}     ${username}
    Input Text    ${PASSWORD_INPUT}   ${password}
    Click Button    ${LOGIN_BUTTON}

Verify Login page is open
    Element Should Be Visible    ${LOGIN_BUTTON} 

Verify error message for invalid credentials
    Element Should Contain    ${ERROR_CONTAINER}    Username and password do not match any user in this service