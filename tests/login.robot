***Settings***
Documentation     A simple WEB test suite using Robot Framework.
Resource    ../resources/pages/login-page.robot
Resource    ../resources/pages/home-page.robot
Resource    ../resources/utils/web-helper.robot
Test Setup       Open the Browser with URL
Test Teardown    Close Browser Session

*** Variables ***
${USERNAME}     standard_user
${PASSWORD}     secret_sauce

***Test Cases***
Open and Close Browser Test
    Verify Login page is open

Login Success Test
    Login with credentials    ${USERNAME}    ${PASSWORD}
    Verify Home page is open

Login Fail Test
    Login with credentials    ${USERNAME}    123
    Verify Login page is open
    Verify error message for invalid credentials