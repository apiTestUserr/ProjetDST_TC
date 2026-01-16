*** Settings ***

Library   SeleniumLibrary

# Ici dans le fichier pom : page object model, je separe la partie technique de la partie logique, et je ,mets que la partie technique
# chaque page web peut etre representée sous forme de fichier robot
#A ce niveau la, on crée que les keywords, pas de test cases

*** Variables ***

${MAIN_MENU}   //ul[@id='menu-main-menu']//a[normalize-space()='{}']


*** Keywords ***

access to URL
       
        [Arguments]   ${URL}   ${Browser}=Chrome
        Open Browser   ${URL}   ${Browser} 
        Maximize Browser Window
        Set Selenium Implicit Wait   10s  # Attendre au max 10 s pour lisser le DOM charger les elements web
        Sleep    5    

 Access To Menu By Name
     
     [Arguments]   ${MENU_NAME}

     Click Element    xpath:${MAIN_MENU.format(${MENU_NAME})}



        
