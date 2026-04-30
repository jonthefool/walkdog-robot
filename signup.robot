*** Settings ***
Documentation        Suite de cadastro Dog Walker

Library        Browser


*** Test Cases ***
Conseguir cadastrar um novo Dog Walker

    ${name}               Set Variable    João Felipe
    ${email}              Set Variable    joaosilva@gmail.com
    ${cpf}                Set Variable    000.000.141-41
    ${cep}                Set Variable    50670260
    ${addressNumber}      Set Variable    1000
    ${addressDetails}     Set Variable    Apt 29
    # 1000


    New Browser     browser=chromium    headless=False
    New Page        https://walkdog.vercel.app/signup

    Wait For Elements State    form h1    visible    timeout=5000
    Get Text    form h1    equal        Faça seu cadastro

    Fill Text        css=input[name=name]                ${name}
    Fill Text        css=input[name=email]               ${email}
    Fill Text        css=input[name=cpf]                 ${cpf}
    Fill Text        css=input[name=cep]                 ${cep}
    Fill Text        css=input[name=addressNumber]       ${addressNumber}
    Fill Text        css=input[name=addressDetails]      ${addressDetails}
    

    Sleep    60
