***Settings***
Library  SeleniumLibrary
***Variables***
${xpath.bouton_my_account}  //span[text()="My Account"]
${xpath.bouton_login}  //ul[contains(@class, "dropdown-menu-right" )]//a[text()="Login"]
${xpath.login_email}  //input[@id="input-email"]
${xpath.login_password}  //input[@id="input-password"]
${xpath.login_button}  //input[@type="submit"]
${xpath.warning_message}  //div[contains(@class, "alert-danger") and contains(text(), "Warning: No match")]
#//div[contains(@class, "alert-dismissible") ][1]

***Keywords***
# login page
#     SeleniumLibrary.Click Element  ${xpath.bouton_my_account}
#     SeleniumLibrary.Click Element  ${xpath.bouton_login}
#     Sleep  2s

enter invalid email and pwd 
    SeleniumLibrary.Input Text  ${xpath.login_email}  testemail2@yopmail.com
    SeleniumLibrary.Input Text  ${xpath.login_password}  incorrectpassword 

# click login button
#     SeleniumLibrary.Click Element  ${xpath.login_button}
#     Sleep  2s

warning message displayed
    SeleniumLibrary.Page Should Contain Element  locator=${xpath.warning_message}  message=No warning message displayed
    Sleep  2s

user not logged in 
    ${url_not_loggedin}=  SeleniumLibrary.Get Location
    BuiltIn.Should Contain   container=${url_not_loggedin}  item=login
