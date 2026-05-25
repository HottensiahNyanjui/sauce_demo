*** Settings ***
Library             SeleniumLibrary
Resource            ../pages/login_page.robot
Resource            ../pages/inventory_page.robot

Test Setup          Open Login Page
Test Teardown       Close Browser


*** Test Cases ***
Valid Login To Saucedemo
    [Documentation]    Verify that login happens with correct credentials.
    Login To Saucedemo    ${STANDARD_USER}    ${PASSWORD}
    Validate User Type    ${STANDARD_USER}
    Page Should Contain Element    ${SHOPPING_CART}

Invalid Login
    [Documentation]    Verifies that incorrect credentials denies access.
    Login To Saucedemo    ${LOCKED_OUT_USER}    ${PASSWORD}
    Validate User Type    ${LOCKED_OUT_USER}
    Element Should Contain    ${LOCKED_USER_ERROR}    ${LOCKED_USER}

Add Product To Cart
    [Documentation]    Verifies that an item can successfully be added to cart.
    Login To Saucedemo    ${STANDARD_USER}    ${PASSWORD}
    Validate User Type    ${STANDARD_USER}
    Element Should Contain    ${PRODUCTS_PAGE}    ${PRODUCTS_PAGE_NAME}
    Add Item To Cart    ${BIKE_LIGHT}
    View Item In Cart
    Wait Until Page Contains    ${BIKE_LIGHT}    timeout=5s
