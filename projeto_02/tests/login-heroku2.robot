*** Comments *** 
Este é um arquivo para desenvolvimento de teste automatizado usando o Robot Framework 

*** Settings *** 
Library      SeleniumLibrary 
Resource     ../resources/locators-heroku.robot

*** Keywords ***  
Fazer login 
    [Arguments]             ${username}             ${password} 
    Open Browser            ${URL}                  chrome 
    Input Text              ${USERNAME_FIELD}       ${username} 
    Input Text              ${PASSWORD_FIELD}       ${password} 
    Click Button            ${LOGIN_BUTTON}

*** Test Cases ***
Login com sucesso
    Fazer login                   tomsmith            SuperSecretPassword!
    Wait Until Element Contains   ${LOGIN_MESSAGE}    You logged into a secure area!
    Capture Page Screenshot

Login com falha de senha inválida
   Fazer login                    tomsmith            CotiTeste2025!
    Wait Until Element Contains   ${LOGIN_MESSAGE}    Your password is invalid!
    Capture Page Screenshot
