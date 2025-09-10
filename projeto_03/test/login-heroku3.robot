*** Comments *** 
Este é um arquivo para desenvolvimento de teste automatizado usando o Robot Framework 
...    
*** Settings *** 
Library         SeleniumLibrary 
Library         ScreenCapLibrary 
Resource        ../resources/locators-heroku.robot 

*** Test Cases *** 
Autenticação de usuário no Heroku com sucesso 
    [Documentation]  Teste de autenticação de usuário com sucesso 
    Start Video Recording 
    Open Browser                     ${URL}                 chrome 
    Input Text                       ${USERNAME_FIELD}      tomsmith 
    Input Text                       ${PASSWORD_FIELD}      SuperSecretPassword! 
    Click Button                     ${LOGIN_BUTTON} 
    Wait Until Element Is Enabled    ${LOGIN_MESSAGE} 
    Element Should Contain           ${LOGIN_MESSAGE}        You logged into a secure area! 
    Capture Page Screenshot 
    Stop Video Recording 
   
Acesso negado de usuário: senha inválida 
    [Documentation]     Teste de negação de acesso para usuário com senha inválida 
    Start Video Recording         
    Open Browser                     ${URL}                 chrome 
    Input Text                       ${USERNAME_FIELD}      tomsmith 
    Input Text                       ${PASSWORD_FIELD}      CotiTeste2025!
    Click Button                     ${LOGIN_BUTTON}        
    Wait Until Element Is Enabled    ${LOGIN_MESSAGE} 
    Element Should Contain           ${LOGIN_MESSAGE}       Your password is invalid! 
    Capture Page Screenshot 
    Stop Video Recording