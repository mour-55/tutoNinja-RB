*** Settings ***
Library  SeleniumLibrary

*** Variables ***
${url}  https://tutorialsninja.com/demo
${browser}  chrome
${product}  Mac
${category}  Desktops
${wrong-category}  Cameras
${all-categories}  All Categories
***Keywords ***
Open Browser
    SeleniumLibrary.Open Browser  url=${url}  browser=chrome
    SeleniumLibrary.Maximize Browser Window  
    sleep  2s

capture screenshot de la page
    SeleniumLibrary.Capture Page Screenshot  filename=register.png
    Sleep  2s

    SeleniumLibrary.Close Browser