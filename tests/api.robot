*** Settings ***
Library    Collections
Library     RequestsLibrary

*** Test Cases ***
Fetch Token
    [Documentation]     Authentication Test
    Create Session    api    https://www.saucedemo.com
    ${body}=    Create Dictionary    Username=standard_user    Password=secret_sauce
    ${response}=    POST On Session    api    /login    json=${body}

    Status Should Be    200    ${response}

    ${token}=     Set Variable    ${response.json()}[token]

    Log     ${token}