*** Settings ***
Library    Selenium2Library

*** Test Cases ***
Open saucedemo webpage
    Open Browser    https://www.saucedemo.com/    Firefox
    Close Browser

Login with valid credentials
    Open Browser    https://www.saucedemo.com/    Firefox
    #Input Text    //*[@id="user-name"]    standard_user
    Input Text    id:user-name    standard_user
    Input Password    id:password    secret_souce
    Click Button    id:login-button
    Page Should Contain Element    //*[@id="shopping_cartcontainer"]/a
    Close Browser

Login with standard_user wrong password
    Open Browser    https://www.saucedemo.com/    Firefox
    Input Text    id:user-name    standard_user
    Input Password    id:password    wrong_souce
    Click Button    id:login-button
    Page Should Contain    Username and password do not match any user in this service
    Close Browser

Login with wrong username and valid password
    Open Browser    https://www.saucedemo.com/    Firefox
    Input Text    id:user-name    wrong_user
    Input Password    id:password    secret_souce
    Click Button    id:login-button
    Page Should Contain    Username and password do not match any user in this service
    Close Browser

Login without username
    Open Browser    https://www.saucedemo.com/    Firefox
    Input Password    id:password    secret_souce
    Click Button    id:login-button
    Page Should Contain    Username is requird
    Close Browser

Login without password
    Open Browser    https://www.saucedemo.com/    Firefox
    Input Text    id:user-name    wrong_user
    Click Button    id:login-button
    Page Should Contain    Password is required
    Close Browser

Buy product and complete checkout
    Open Browser    https://www.saucedemo.com/    Firefox
    Input Text    id:user-name    standard_user
    Input Password    id:password    secret_souce
    Click Button    id:login-button