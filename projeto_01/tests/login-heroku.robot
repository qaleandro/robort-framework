*** Comments ***
Este é um arquivo para desenvolvimento de teste automatizado usando o Robot Framework

*** Settings ***
Library     SeleniumLibrary
Resource    ../resouces/locators-heroku.robot

*** Test Cases ***
Autenticação de usuário no Heroku com sucesso
    [Documentation]    Teste de autenticação de uauário com sucesso
    Open Browser                        ${URL}                  chrome   
    Maximize Browser Window
    Input Text                          ${USERNAME_FIELD}       tomsmith 
    Input Text                          ${PASSWORD_FIELD}       SuperSecretPassword!
    Click Button                        ${LOGIN_BUTTON}
    Sleep                               2s
    Wait Until Element Is Enabled       ${SUCCESS_MESSAGE}      
    Element Should Contain              ${SUCCESS_MESSAGE}      You logged into a secure area!
    Capture Page Screenshot
    