*** Settings ***
Library     SeleniumLibrary
Resource    ./login_page.robot


*** Keywords ***
Add Item To Cart
    [Documentation]    Verifies that items can be added to the cart.
    [Arguments]    ${TARGET_PRODUCT}
    Wait Until Element Is Visible    ${ADD_ITEM}    timeout=5s
    ${products}=    Get WebElements    css:.inventory_item
    FOR    ${product}    IN    @{products}
        ${name}=    Get Text    css:[data-test="inventory_item_name"]
        IF    ${name} == ${TARGET_PRODUCT}
            ${button}=    Get WebElement    xpath:.//button
            Wait Until Element Is Visible    ${button}    timeout=5s
            Scroll Element Into View    ${button}
            Click Button    ${button}
            BREAK
        END
    END

View Item In Cart
    [Documentation]    Verifies that item has been added to cart.
    Click Element    ${SHOPPING_CART}
    Wait Until Element Is Visible    ${CART_PAGE_BUTTON}    timeout=5s
