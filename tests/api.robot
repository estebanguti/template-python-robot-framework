*** Settings ***
Documentation     A simple API test suite using Robot Framework.
Library           RequestsLibrary
Library           JSONLibrary
Library           Collections
Resource          ../resources/utils/api-helper.robot

*** Variables ***
${API_URL}     https://vpic.nhtsa.dot.gov/api/vehicles/getallmanufacturers?format=json

*** Test Cases ***
Verify API call is success
    ${response}=    GET  ${API_URL}
    Status Should Be    200    ${response}

Verify Countries from Nissan are returned
    ${response}=    GET  ${API_URL}
    Status Should Be    200    ${response}
    ${results}=    Get Value From Json    ${response.json()}    $.Results
    Should Not Be Empty    ${results}
    ${countries}=    Extract Countries By Manufacture    ${results}    NISSAN
    ${expected}=    Create List    JAPAN    UNITED STATES (USA)    MEXICO
    Lists Should Be Equal    ${countries}    ${expected}