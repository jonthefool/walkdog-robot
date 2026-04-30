*** Settings ***
Documentation        Suite de testes da home page
Library              Browser

*** Test Cases ***
Home page deve estar online
    New Browser           chromium    headless=False
    New Context

    # Aumenta o tempo máximo para navegação e outras operações
    Set Browser Timeout   30s    scope=Test

    New Page              https://walkdog.vercel.app

    # Espera o H1 existir/ficar visível antes de validar o texto
    Wait For Elements State    h1    visible    30s

    # Validação
    Get Text              h1    equal    Cuidado e diversão em cada passo

    Take Screenshot

    Close Browser