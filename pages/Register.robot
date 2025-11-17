*** Settings ***
Library  SeleniumLibrary
*** Variables ***
${xpath.bouton_my_account}  //span[text()="My Account"]
${xpath.bouton_register}  //ul[contains(@class, "dropdown-menu-right" )]//a[text()="Register"]
${xpath.text_register_account}  //h1[text() ="Register Account"]
${xpath.register_firstname}  //input[@id="input-firstname"]
${xpath.register_lastname}  //input[@id="input-lastname"]
${xpath.register_email}  //input[@id="input-email"]
${xpath.register_telephone}  //input[@id="input-telephone"]
${xpath.register_password}  //input[@id="input-password"]   
${xpath.register_confirm_password}  //input[@id="input-confirm"]
${xpath.register_privacy_policy}  //input[@name="agree"]
${xpath.register_continue_button}  //input[@type="submit"]
${xpath.text_account_created}  //div[@id="content"]/following::p[text()="Your Account Has Been Created!"]

*** Keywords ***
Open register page
     SeleniumLibrary.Click Element  ${xpath.bouton_my_account}
    SeleniumLibrary.Click Element  ${xpath.bouton_register}
    Sleep  2s
    # Verification de la presence du texte "Register Account"
    SeleniumLibrary.Page Should Contain Element  locator=${xpath.text_register_account}  message=wrong page displayed  
Insert text
    SeleniumLibrary.Input Text  ${xpath.register_firstname}  Kenza    
    SeleniumLibrary.Input Text  ${xpath.register_lastname}  Mour
    #... remplir les autres champs du formulaire
   ${random_email}  String.Generate Random String  8  [LETTERS] [LOWER]  

    SeleniumLibrary.Input Text  ${xpath.register_email}  ${random_email}@gmail.com
    SeleniumLibrary.Input Text  ${xpath.register_telephone}  0612345678
    SeleniumLibrary.Input Text  ${xpath.register_password}  Password123   
    SeleniumLibrary.Input Text  ${xpath.register_confirm_password}  Password123
    SeleniumLibrary.Click Element  ${xpath.register_privacy_policy}
    Sleep  3s

Submit registration
    # Ajouter l'action pour cliquer sur le bouton "continuer"
    SeleniumLibrary.Click Element  ${xpath.register_continue_button}
    Sleep  3s

succes registration
        # Ajouter une vérification pour confirmer que le compte a été créé avec succès
    # SeleniumLibrary.Page Should Contain  ${xpath.text_account_created}  message=Account creation failed 
    # Sleep  2s
    ${url_success}=  SeleniumLibrary.Get Location
    BuiltIn.Should Contain   container=${url_success}  item=/success

