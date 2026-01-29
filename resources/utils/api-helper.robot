*** Settings ***
Documentation     A resource file with reusable keywords and variables for api.
Library           RequestsLibrary
Library           JSONLibrary
Library           Collections

*** Keywords ***
Extract Countries By Manufacture
    [Arguments]    ${results}    ${manufacture}
    ${countries}=    Create List
    FOR    ${item}    IN     @{results[0]}
        ${mfr_common}=    Set Variable    ${item['Mfr_CommonName']}
        ${is_match}=    Run Keyword And Return Status    
        ...    Should Be Equal As Strings    ${manufacture}    ${mfr_common}    ignore_case=True
        IF    ${is_match}
            Append To List    ${countries}    ${item['Country']}
        END
    END
    RETURN    ${countries}