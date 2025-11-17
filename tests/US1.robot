*** Settings ***
Library  SeleniumLibrary
Library  String 
Resource  ../conf/importResource.robot
Test Setup  Open Browser
Test Teardown  Capture screenshot de la page

*** Variables ***

#robot US1_inscr_auth_user.robot 

# pour utiliser des variables on  utilise ${url}
# pour utiliser une liste on met @{list_profil} omar noura mohamed 
# pour utiliser des dictionnaires &{}, on l utilise souvent dans les fichiers JSON

*** Test Cases ***
Inscription d'un Nouveau Compte
    [Documentation]    Ce cas de test verifie l'inscription d'un nouveau utilisateur
    [Tags]  RBF001

    Given L'utilisateur est sur la page d'inscription

    When il remplit tous les champs du formulaire

    And il clique sur le bouton ""continuer""

    Then le compte de l'utilisateur est créé avec succès

Se connecter avec des identifiants valide
    [Documentation]    Ce cas de test verifie la connexion d'un utilisateur avec des identifiants valides
    [Tags]  RBF002

    Given L'utilisateur est sur la page de login

    When il entre un email et un password valide

    And clique sur le bouton ""Login""

    Then l'utilisateur est bien connecté 

Se connecter avec des identifiants invalide
    [Documentation]    Ce cas de test verifie la connexion d'un utilisateur avec des identifiants invalides
    [Tags]  RBF003

    Given L'utilisateur est sur la page de login

    When il entre un email et un password invalide

    And clique sur le bouton ""Login""

    Then un message d'erreur ""Warning: No match"" s'affiche

    And l'utilisateur n'est pas connecté




***Keywords *** 


L'utilisateur est sur la page d'inscription
    Open register page

il remplit tous les champs du formulaire
    Insert text

il clique sur le bouton ""continuer""
    Submit registration

le compte de l'utilisateur est créé avec succès   
    succes registration

##### test case 2
# TODO comment separer les ca de test piur qu ils seront plus lisibles 
L'utilisateur est sur la page de login
    login page

il entre un email et un password valide
    enter email and pwd

clique sur le bouton ""Login""
    click login button

l'utilisateur est bien connecté
    user logged in

###### Test case 3

il entre un email et un password invalide
    enter invalid email and pwd 

un message d'erreur ""Warning: No match"" s'affiche
    warning message displayed

l'utilisateur n'est pas connecté
    user not logged in
