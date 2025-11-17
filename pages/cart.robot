***Settings***
Library  SeleniumLibrary

***Variables***
${xpath.add_product_to_cart_button}  //button[@onclick="cart.add('43', '1');"]
${xpath.add_2ndProduct_to_cart_button}  //button[@onclick="cart.add('44', '1');"]
${xpath.cart_button}  //div[@id="cart"]//button
${xpath.message_cart_success}  //div[contains(@class,"alert-success")]
${xpath.remove_product_button}  //div[@id="cart"]//td[a[text()='MacBook Air']]/following-sibling::td//button[contains(@title, "Remove")]
${xpath.total_amount}  //table[@class="table table-bordered"]//following::tr[4]//child::td[2]
***Keywords***
add product to cart

    SeleniumLibrary.Click Element  ${xpath.add_product_to_cart_button}
    Sleep  2s

cart shows 1 item with product price
    ${cart_text}=    SeleniumLibrary.Get Text    ${xpath.cart_button}
    Log To Console    Cart text: ${cart_text}

    ${expected_text}=    Set Variable    1 item(s) - $602.00
    Should Contain    ${cart_text}    ${expected_text}    message=Cart does not show correct item count and price
   
   
 
    # ${cart_text}=  SeleniumLibrary.Get Text  //div[@id="cart"]//button
    # Log To Console  Cart text: ${cart_text}
    # Should Contain  ${cart_text}  1 item(s) - $602.00  message=Cart does not show correct item count and price
    # Sleep  2s
confirmation message displayed adding product to cart
    SeleniumLibrary.Page Should Contain Element  ${xpath.message_cart_success}  message=No confirmation message displayed after adding product to cart
    Sleep  2s

add second product to cart
    SeleniumLibrary.Click Element   ${xpath.add_2ndProduct_to_cart_button}
    Sleep  2s

click on cart button
    SeleniumLibrary.Click Element  ${xpath.cart_button}
    Sleep  2s

Recover total amount before product removal
    Wait Until Element Is Visible    ${xpath.total_amount}    15s
    ${amount_before}=    Get Text    ${xpath.total_amount}
    Log To Console    Total avant suppression: ${amount_before}
    [Return]  ${amount_before}

delete one product from cart
    Click Button    ${xpath.remove_product_button}
    

verify product removed from cart
    ${cart_text_after_removal}=    Get Text    ${xpath.cart_button}
    Log To Console    Cart text after removal: ${cart_text_after_removal}
    ${expected_text_after_removal}=    Set Variable    1 item(s) - $602.00
    Should Contain    ${cart_text_after_removal}    ${expected_text_after_removal}

verify total amount updated after product removal
    ${total_after}=    Get Text    ${xpath.total_amount}
    Log To Console    Total après suppression: ${total_after}
    Should Not Be Equal    ${total_after}   ${total_before}    message=Total amount did not update after product removal


# Recover the total amount before product removal
#     ${amount_before}=    Get Text    ${xpath.total_amount}
#     #pour rendre la variable accessible f ts l test
#     Set Global Variable  ${amount_before}    ${amount_before}
#     Log To Console    Total avant suppression: ${amount_before}

# delete one product from cart
#     SeleniumLibrary.Click Button  ${xpath.remove_product_button}
#     Wait Until Element Is Enabled   ${xpath.remove_product_button}   10s


# verify product removed from cart
#     ${cart_text_after_removal}=    SeleniumLibrary.Get Text    ${xpath.cart_button}
#     Log To Console    Cart text after removal: ${cart_text_after_removal}

#     ${expected_text_after_removal}=    Set Variable    1 item(s) - $602.00
#     Should Contain    ${cart_text_after_removal}    ${expected_text_after_removal}    message=Cart does not show correct item count and price after removal
   
# verify total amount updated after product removal
    
#     ${total_after}=    Get Text    ${xpath.total_amount}
#     Log To Console    Total après suppression: ${total_after}

#     Should Not Be Equal    ${total_after}   ${amount_before}   message=Total amount did not update after product removal
  