*** Settings ***
# Importar as bibliotecas do programa de teste
Library    SeleniumLibrary     #Recusrsos do Selenium
Library    OperatingSystem     #Recursos do sistema operacional
Library    Screenshot          #Recursos de captura de tela

*** Variables ***
# Definie as variáveis do prgrama de teste
${BROWSER}                chrome
${URL_LOGINPAGE}          https://opensource-demo.orangehrmlive.com/web/index.php/auth/login
${URL_SECUREPAGE}         https://opensource-demo.orangehrmlive.com/web/index.php/dashboard/index
${INPUT_USERNAME}         //*[@id="app"]/div[1]/div/div[1]/div/div[2]/div[2]/form/div[1]/div/div[2]/input
${INPUT_PASSWORD}         //*[@id="app"]/div[1]/div/div[1]/div/div[2]/div[2]/form/div[2]/div/div[2]/input
${BUTTON_LOGIN}           //*[@id="app"]/div[1]/div/div[1]/div/div[2]/div[2]/form/div[3]/button

*** Test Cases ***
Scenario: Autenticação de usuário com sucesso
    # Cenário de teste para autenticação de usuário no sistema
    Given Eu estou na página de login de usuário
    AND Eu preencho o campo de nome de usuário
    AND Eu preencho o campo de senha de usuário
    WHEN Eu solicito o acesso ao sistema
    THEN Eu sou redirecionado para a página segura do sistema

*** Keywords ***
Eu estou na página de login de usuário
    # Passo para acessar a página de login do sistema
    Open Browser                        ${URL_LOGINPAGE}        ${BROWSER}
    Maximize Browser Window
    Capture Page Screenshot             ./screenshots/1_Abrir_pagina_de_login.png

Eu preencho o campo de nome de usuário
    # Passo para preencher o campo de nome de usuário
    Sleep                                2s
    Input Text                           ${INPUT_USERNAME}     Admin
    Capture Page Screenshot              ./screenshots/2_Preencher_nome_do_usuário.png

Eu preencho o campo de senha de usuário
    # Passo para preencher o campo de senha de usuário
    Sleep                                 2s
    Input Text                            ${INPUT_PASSWORD}     admin123
    Capture Page Screenshot               ./screenshots/3_Preencher_senha_do_usuário.png

Eu solicito o acesso ao sistema
    # Passo para solicitar o acesso ao sistema
    Sleep                                 3s    
    Click Element                         ${BUTTON_LOGIN}
    Capture Page Screenshot               ./screenshots/4_Solicitar_acesso.png

Eu sou redirecionado para a página segura do sistema
    # Passo para verificar se o usuário foi redirecionado para a página segura do sistema
    Sleep                                  1s
    ${CURRENT_URL}                         Get Location
    Should Be Equal                        ${CURRENT_URL}        ${URL_SECUREPAGE}
    Capture Page Screenshot                ./screenshots/5_Autenticacao_realizada_ com_sucesso.png    
    Close Browser


