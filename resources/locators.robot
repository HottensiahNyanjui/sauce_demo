*** Settings ***
Library     SeleniumLibrary


*** Variables ***
${USERNAME_FIELD}       id=user-name
${PASSWORD_FIELD}       id=password
${LOGIN_PAGE}           css:[data-test="login-container"]
${LOGIN_BUTTON}         id=login-button
${LOCKED_USER_ERROR}    css:[data-test="error"]
${PRODUCTS_PAGE}        css:[data-test="title"]
${SHOPPING_CART}        css:[data-test="shopping-cart-link"]
${CART_PAGE_BUTTON}     id=checkout
${ADD_ITEM}             xpath=//*[@id="add-to-cart-sauce-labs-backpack"]
${CART_ITEM}            css:[data-test="inventory-item"]
