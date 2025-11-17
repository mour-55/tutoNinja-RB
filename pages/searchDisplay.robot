***Settings***
Library  SeleniumLibrary
Library  Collections

***Variables***
${xpath.view_mode_grid}  //button[@id="grid-view"]
${xpath.view_mode_list}  //button[@id="list-view"]
${xpath.product_names}     //div[contains(@class,"product-layout")]//h4/a

***Keywords***  
click on grid view
    SeleniumLibrary.Click Element  ${xpath.view_mode_grid}

click on list view
    SeleniumLibrary.Click Element  ${xpath.view_mode_list}

 ######################

same products displayed in grid and list view
#### ca teste plus long mais ca permet de voir les noms des produits dans chaque vue ####
    SeleniumLibrary.Click Element    ${xpath.view_mode_grid}
    Wait Until Page Contains Element    ${xpath.product_names}    timeout=10s
    ${grid_products}=    Get WebElements    ${xpath.product_names}
    ${grid_names}=    Create List
    FOR    ${pdt}    IN    @{grid_products}
        ${text}=    Get Text    ${pdt}
        Append To List    ${grid_names}    ${text}
    END
    Log To Console    Produits en GRID: ${grid_names}

    SeleniumLibrary.Click Element    ${xpath.view_mode_list}
    Wait Until Page Contains Element    ${xpath.product_names}    timeout=10s
    ${list_products}=    Get WebElements    ${xpath.product_names}
    ${list_names}=    Create List
    FOR    ${pdt}    IN    @{list_products}
        ${text}=    Get Text    ${pdt}
        Append To List    ${list_names}    ${text}
    END
    Log To Console    Produits en LIST: ${list_names}

    Lists Should Be Equal    ${grid_names}    ${list_names}
    BuiltIn.Should Be Equal As Integers  ${grid_names}  ${list_names}  message=Number of products differ between grid and list view

    ######## si je veux juste compter les produits dans les deux vues ########
    # ${products_in_grid}=  SeleniumLibrary.Get Element Count  ${xpath.product_names}
    # ${products_in_list}=  SeleniumLibrary.Get Element Count  ${xpath.product_names}
    # Log To Console    Nombre de produits (grid): ${products_in_grid}
    # Log To Console    Nombre de produits (list): ${products_in_list}
    # BuiltIn.Should Be Equal As Integers  ${products_in_grid}  ${products_in_list}  message=Number of products differ between grid and list view