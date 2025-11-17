*** Settings ***
*** Variables ***
${xpath.bouton_my_account}  //span[text()="My Account"]
${xpath.bouton_login}  //ul[contains(@class, "dropdown-menu-right" )]//a[text()="Login"]
${xpath.login_email}  //input[@id="input-email"]
${xpath.login_password}  //input[@id="input-password"]
${xpath.login_button}  //input[@type="submit"]

***Keywords ***
login page
    SeleniumLibrary.Click Element  ${xpath.bouton_my_account}
    SeleniumLibrary.Click Element  ${xpath.bouton_login}
    Sleep  2s

enter email and pwd 
    SeleniumLibrary.Input Text  ${xpath.login_email}  kenza17@gmail.com
    SeleniumLibrary.Input Text  ${xpath.login_password}  1234 

click login button
    SeleniumLibrary.Click Element  ${xpath.login_button}
    Sleep  2s

user logged in 
    ${url_loggedin}=  SeleniumLibrary.Get Location
    BuiltIn.Should Contain   container=${url_loggedin}  item=account