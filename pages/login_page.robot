*** Settings ***
Library     SeleniumLibrary
Resource    ../resources/environment.robot
Resource    ../resources/locators.robot
Resource    ../resources/testdata.robot
Resource    ../resources/credentials.robot


*** Keywords ***
Open Login Page
    [Documentation]    Loads the SauceDemo Page
    Open Browser    ${URL}    ${BROWSER}    options=add_argument("--incognito")
    Wait Until Element Is Visible    ${LOGIN_BUTTON}    timeout=5s
    Maximize Browser Window

Login To Saucedemo
    [Documentation]    Enters credentials and logs onto Saucedemo
    [Arguments]    ${USERNAME}    ${PASSWORD}
    Wait Until Element Is Visible    ${USERNAME_FIELD}    timeout=5s
    Input Text    ${USERNAME_FIELD}    ${USERNAME}
    Wait Until Element Is Visible    ${PASSWORD_FIELD}    timeout=5s
    Input Text    ${PASSWORD_FIELD}    ${PASSWORD}
    Click Button    ${LOGIN_BUTTON}

Validate User Type
    [Documentation]    Verifies the username of logged in user.
    [Arguments]    ${USERNAME}
    IF    '${USERNAME}' == '${STANDARD_USER}'
        Log    Standard User Logged In
    ELSE
        Log    Invalid User.
    END
