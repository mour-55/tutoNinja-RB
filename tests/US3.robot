***Settings***
Library  SeleniumLibrary
Resource  ../conf/importResource.robot
Test Setup  Open Browser
Test Teardown  capture screenshot de la page

***Variables***

***Test Cases***

Ajouter un produit au panier depuis la page de recherche
    [Documentation]   Ce cas de test verifie l'ajout d'un produit au panier depuis la page de recherche
    [Tags]  RBF008  

    Given L'utilisateur est sur la page recherche du produit
    
    AND le produit recherché est affiché 
    
    When il clique sur le bouton ""Add to cart""
    
    Then le panier affiche ""1 item(s)"" + le prix du produit

    And un message de confirmation d'ajout au panier s'affiche en haut de la page

ajouter deux produits au panier et supprimer un pour voir la mise à jour du montant totale
    [Documentation]   Ce cas de test verifie l'ajout de deux produits au panier et la suppression d'un produit pour voir la mise à jour du montant totale
    [Tags]  RBF009

    Given L'utilisateur a ajouté deux produits au panier
    
    When il supprime un des deux produit 
    
    Then le produit est supprimé du panier instantanément
    
    And le montant totale est mis à jour







***Keywords***
################## 1st test case #################
L'utilisateur est sur la page recherche du produit
    click on search icon
    enter product name 
    select product category
    click on search button

le produit recherché est affiché 
    product displayed in search results

il clique sur le bouton ""Add to cart""
    add product to cart

le panier affiche ""1 item(s)"" + le prix du produit
    cart shows 1 item with product price

un message de confirmation d'ajout au panier s'affiche en haut de la page
    confirmation message displayed adding product to cart

################## 2nd test case #################

L'utilisateur a ajouté deux produits au panier
    click on search icon
    enter product name 
    select product category
    click on search button
    add product to cart
    add second product to cart
    
il supprime un des deux produit 
    click on cart button
    ${amount_before}  Recover total amount before product removal
    log  ${amount_before}  
    Set Global Variable   ${total_before}  ${amount_before}
    delete one product from cart

le produit est supprimé du panier instantanément
    click on cart button
    verify product removed from cart

le montant totale est mis à jour
    click on cart button
    verify total amount updated after product removal
