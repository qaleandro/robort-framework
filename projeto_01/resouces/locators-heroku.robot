*** Comments ***
Este é um arquivo de configuração para definir as variáveis de teste do Robot Framework

*** Variables ***

${URL}                   https://the-internet.herokuapp.com/login 
${USERNAME_FIELD}        //*[@id="username"]
${PASSWORD_FIELD}        //*[@id="password"]
${LOGIN_BUTTON}          //*[@id="login"]/button
${SUCCESS_MESSAGE}       //*[@id="flash"]

