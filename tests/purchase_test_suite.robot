*** Settings ***

Resource   ../pages/home_page.robot



*** Variables ***

${url}   https://shop-in.ovh/


# Le fichier robot sous le dossier tests represente la suite de tests, chaque cas de test est une etape de *** Test Cases ***
*** Test Cases ***

Purchase an existing Product


    access to URL   ${url}
    Access To Menu By Name    'Contact'