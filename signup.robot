*** Settings ***
Documentation        Suite de cadastro Dog Walker

Library        Browser    timeout=30s    


*** Test Cases ***
Conseguir cadastrar um novo Dog Walker

    ${name}               Set Variable    Joseph Murphy
    ${email}              Set Variable    joseph.murphy@gmail.com
    ${cpf}                Set Variable    00000014141
    ${cep}                Set Variable    50030150
    ${addressStreet}      Set Variable    Avenida Alfredo Lisboa
    ${addressNumber}      Set Variable    810
    ${addressDetails}     Set Variable    Sala 101/202
    ${addressDistrict}    Set Variable    Recife
    ${addressCityUf}      Set Variable    Recife/PE
    ${cnh}                Set Variable    toretto.jpg

    Access signup page
    Fill signup form    ${name}    ${email}    ${cpf}    ${cep}    ${addressStreet}    ${addressDistrict}    ${addressCityUf}    ${addressNumber}    ${addressDetails}    ${cnh}
    Submit signup form
    Popup confirmation    Recebemos o seu cadastro e em breve retornaremos o contato.

*** Keywords ***

Access signup page
    New Browser     browser=chromium    headless=False
    New Page        https://walkdog.vercel.app/signup

    Wait For Elements State    form h1    visible    timeout=10000
    Get Text    form h1    equal        Faça seu cadastro


Fill signup form
    [Arguments]    ${name}    ${email}    ${cpf}    ${cep}    ${addressStreet}    ${addressDistrict}    ${addressCityUf}    ${addressNumber}    ${addressDetails}   ${cnh}
    Fill Text        css=input[name=name]                ${name}
    Fill Text        css=input[name=email]               ${email}
    Fill Text        css=input[name=cpf]                 ${cpf}
    Fill Text        css=input[name=cep]                 ${cep}
    
    Click            css=input[type=button][value$=CEP]      

    Get Property    css=input[name=addressStreet]        value    equal    ${addressStreet}
    Get Property    css=input[name=addressDistrict]      value    equal    ${addressDistrict}
    Get Property    css=input[name=addressCityUf]        value    equal    ${addressCityUf}

    Fill Text        css=input[name=addressNumber]       ${addressNumber}
    Fill Text        css=input[name=addressDetails]      ${addressDetails}

    Upload File By Selector   css=input[type=file]    ${EXECDIR}/${cnh}

Submit signup form
    Click    css=.button-register

Popup confirmation
    [Arguments]    ${expected_text}
    Wait For Elements State    css=.swal2-html-container    visible    5
    Get Text                   css=.swal2-html-container    equal      ${expected_text}
    
    Sleep    10
