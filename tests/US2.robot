***Settings***
Library  SeleniumLibrary
Library  String
Library  Collections
Resource  ../conf/importResource.robot          
Test Setup  Open Browser
Test Teardown  Capture screenshot de la page    

*** Variables ***


***Test Cases ***
Verifier la naviguation à la page ""Search"" depuis la page d'accueil
    [Documentation]   Ce cas de test verifie la naviguation à la page ""Search"" depuis la page d'accueil
    [Tags]  RBF004

    Given L'utilisateur est sur la page d'accueil
    
    When il clique sur l'icône de recherche
    
    Then l'utilisateur est redirigé vers la page ""Search""
    
    And l'url de le page contient le nom ""/Search""

Rechercher un produit en sélectionnant la catégorie qui lui correspond.
    [Documentation]   Ce cas de test verifie la recherche d'un produit en sélectionnant la catégorie qui lui correspond.
    [Tags]  RBF005

    Given L'utilisateur est sur la page de recherche 
    
    When il entre le nom du produit 
    
    And sélectionne sa catégorie
    
    And clique sur le bouton ""Search""
    
    Then le produit est bien affiché sur les résultats de la recherche

Rechercher un produit en sélectionnant une catégorie incorrecte.
    [Documentation]   Ce cas de test verifie la recherche d'un produit en sélectionnant une catégorie incorrecte.
    [Tags]  RBF006

    Given L'utilisateur est sur la page de recherche 
    
    When il entre le nom du produit 
    
    And sélectionne une catégorie incorrecte
    
    And clique sur le bouton ""Search""
    
    Then le produit n'est pas affiché
    
    And un texte ""There is no product that matches the search criteria."" s'affiche sur la page

Vérifier l'affichage des produits recherchés avec la vue ""List"" et la vue ""Grid""
    [Documentation]   Ce cas de test verifie l'affichage des produits recherchés avec la vue ""List"" et la vue ""Grid""
    [Tags]  RBF007

    Given L'utilisateur a fait la recherche avec un nom de produit
    
    AND la page affiche les nombres de produits sous la vue ""Grid""
    
    When il modifie la vue d'affichage des produits affichés pour la vue ""List""
    
    Then les mêmes produits sont affichés
    




***Keywords***
######### test case 1 #########
L'utilisateur est sur la page d'accueil

    SeleniumLibrary.Go To  ${url}
    Sleep  2s

il clique sur l'icône de recherche
    click on search icon

l'utilisateur est redirigé vers la page ""Search""
    SeleniumLibrary.Page Should Contain Element  locator=${xpath.search_icon}  message=wrong page displayed

l'url de le page contient le nom ""/Search""
    ${url_search}=  SeleniumLibrary.Get Location    
    BuiltIn.Should Contain   container=${url_search}  item=/search

######### test case 2 #########
L'utilisateur est sur la page de recherche 
    click on search icon
    #TODO verifier si c la bonne procedure a suivre ou je dois mettre URL/search directement 
    
il entre le nom du produit
    enter product name 

sélectionne sa catégorie
    select product category

clique sur le bouton ""Search""
    click on search button

le produit est bien affiché sur les résultats de la recherche
    product displayed in search results

######## test case 3 #########

sélectionne une catégorie incorrecte
    select wrong category

le produit n'est pas affiché
    product not displayed in search results

un texte ""There is no product that matches the search criteria."" s'affiche sur la page
    message displayed selecting wrong category

########## test case 4 #########
L'utilisateur a fait la recherche avec un nom de produit
    click on search icon
    enter product name 
    select all categories
    click on search button

la page affiche les nombres de produits sous la vue ""Grid""
    click on grid view

il modifie la vue d'affichage des produits affichés pour la vue ""List""
    click on list view

les mêmes produits sont affichés
    same products displayed in grid and list view