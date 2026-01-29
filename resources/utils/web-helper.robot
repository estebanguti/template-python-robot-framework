*** Settings ***
Documentation    A resource file with reusable keywords and variables for web.
Library          SeleniumLibrary

*** Variables ***
${BROWSER}      chrome
${URL}          https://www.saucedemo.com/v1/index.html 

*** Keywords ***
Open the Browser with URL
    Open Browser    ${URL}    ${BROWSER}

Close Browser Session
    Close Browser