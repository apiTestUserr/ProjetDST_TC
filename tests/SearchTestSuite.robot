*** Settings ***

Documentation  Cette Suite de Tests est pour valider le module de recherche de ShopIn
Library   SeleniumLibrary
Resource   ../pages/home_page.robot

*** Variables ***

${URL}   https://shop-in.ovh/ 

${Browser}   Chrome

${search_locator}   xpath://button[@aria-label='Search'] 

${text_locator}   xpath://input[@type="search"]
${text_value}   Air Jordan 1 Low

*** Test Cases ***

Search Product in Chaussure

    access to URL    ${URL}    ${Browser} 
    Search Air Jordon shose


*** Keywords ***
   

Search Air Jordon shose
       Wait Until Element Is Visible   ${search_locator}  # Dans le cas ou le DOM n'arrive pas a charger les elements web, utilisez les attentes explicites qui utilisent les conditions
       Click Element   ${search_locator}
       Input Text   ${text_locator}   ${text_value} 
       Press Keys   ${text_locator}   ENTER
       Page Should Contain   ${text_value}   # cette ligne sert a comparer un resultat attendu a un resultat actuel pour valider le test
       Sleep   5     
