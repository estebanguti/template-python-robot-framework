*** Settings ***
Documentation    All the page objects and keywords for the home page.
Library          SeleniumLibrary

*** Variables ***
${SHOPPING_CART}     id:shopping_cart_container

*** Keywords ***
Verify Home page is open
    Element Should Be Visible    ${SHOPPING_CART} 