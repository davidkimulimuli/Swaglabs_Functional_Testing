*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BROWSER}    Chrome

*** Test Cases ***
TC_10 Remove Product From Cart
    [Documentation]    Verify that a user can remove a previously added product from the cart

    Open Browser    https://www.saucedemo.com/    ${BROWSER}

    Input Text    id:user-name    standard_user
    Input Text    id:password    secret_sauce
    Click Button    id:login-button

   Click Button    id:add-to-cart-sauce-labs-backpack
    Click Element    class:shopping_cart_link

    Wait Until Element Is Visible    id:remove-sauce-labs-backpack    10s
    Click Element    id:remove-sauce-labs-backpack

    Capture Page Screenshot

    Page Should Contain    Your Cart

    Close Browser