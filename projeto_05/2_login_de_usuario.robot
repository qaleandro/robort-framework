*** Settings *** 
# Importar as bibliotecas do programa de teste 
Library     SeleniumLibrary     #Recursos do Selenium 
Library     OperatingSystem     #Recursos do sistema operacional 
Library     Screenshot          #Recursos de captura de tela 

# Setup e Tardown para cada caso de teste 
Test Setup         Criar pasta de screenshots 
Test Teardown      Fechar navegador 

*** Variables *** 
# Variáveis principais 
${BROWSER}                chrome 
${URL_LOGINPAGE}          https://opensource-demo.orangehrmlive.com/web/index.php/auth/login 
${URL_SECUREPAGE}         https://opensource-demo.orangehrmlive.com/web/index.php/dashboard/index 

# Variáveis de captura de tela 
${INPUT_USERNAME}         //*[@id="app"]/div[1]/div/div[1]/div/div[2]/div[2]/form/div[1]/div/div[2]/input 
${INPUT_PASSWORD}         //*[@id="app"]/div[1]/div/div[1]/div/div[2]/div[2]/form/div[2]/div/div[2]/input 
${BUTTON_LOGIN}           //*[@id="app"]/div[1]/div/div[1]/div/div[2]/div[2]/form/div[3]/button 

# Variáveis de configurações 
${SCREENSHOT_FOLDER}      ./screenshots/1_login_de_usuarios

*** Test Cases *** 
Scenario: Autenticação de usuário com sucesso 
    # Cenário de teste para autenticação de usuário no sistema 
    Given Eu estou na página de login de usuário 
    And Eu preencho o campo de nome de usuário 
    And Eu preencho o campo de senha de usuário 
    When Eu solicito o acesso ao sistema 
    Then Eu sou redirecionado para a página segura do sistema 

*** Keywords *** 
Criar pasta de screenshots 
# Passo para abrir o navegador e criar a pasta de screenshots Create Directory 
   Create Directory                      ${SCREENSHOT_FOLDER}       
Fechar navegador
# Passo para fechar o navegador após o teste 
    Close BROWSER
Eu estou na página de login de usuário 
# Passo para acessar a página de login do sistema
    Open Browser                         ${URL_LOGINPAGE}         ${BROWSER} 
    Maximize Browser Window 
    Capture Page Screenshot              ${SCREENSHOT_FOLDER}/1_Abrir_pagina_de_login.png 
Eu preencho o campo de nome de usuário 
# Passo para preencher o campo de nome de usuário 
    Sleep                                2s 
    Input Text                           ${INPUT_USERNAME}         Admin 
    Capture Page Screenshot              ${SCREENSHOT_FOLDER}/2_ Preencher_nome_do_usuario.png 
Eu preencho o campo de senha de usuário 
# Passo para preencher o campo de senha de usuário 
    Sleep                                2s 
    Input Text                           ${INPUT_PASSWORD}          admin123 
    Capture Page Screenshot              ${SCREENSHOT_FOLDER}/3_Preencher_senha_do_usuario.png 
Eu solicito o acesso ao sistema 
# Passo para solicitar o acesso ao sistema 
    Sleep                                2s 
    Click Element                        ${BUTTON_LOGIN} 
    Capture Page Screenshot              ${SCREENSHOT_FOLDER}/4_Solicitar_acesso.png 
Eu sou redirecionado para a página segura do sistema 
# Passo para verificar se o usuário foi redirecionado para a página seguraistema
    Sleep                                2s 
    ${CURRENT_URL}                       Get Location 
    Should Be Equal                      ${CURRENT_URL}         ${URL_SECUREPAGE} 
    Capture Page Screenshot              ${SCREENSHOT_FOLDER}/5_Autenticacao_realizada_com_sucesso.png