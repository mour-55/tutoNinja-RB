***Settings***
Library  SeleniumLibrary

***Variables***
${xpath.search_icon}  //div[@id="search"]//button[@type="button" and contains(@class, "btn btn-default")]
${xpath.search_page_identifier}  //a[text()="Search"] or //h1[text()="Search"]

***Keywords***

click on search icon
    SeleniumLibrary.Click Element  ${xpath.search_icon}
    Sleep  2s

user is redirected to search page
    SeleniumLibrary.Page Should Contain Element  locator=${xpath.search_page_identifier}  message=wrong page displayed
    Sleep  2s