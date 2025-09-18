*** Settings ***
Documentation     A test suite for valid login.
...
...               Keywords are imported from the resource file
Default Tags      positive
Library    SeleniumLibrary

*** Variables ***
${LOGIN_URL}    https://www.saucedemo.com/v1/
${BROWSER}      Chrome
${URL}          https://www.saucedemo.com/v1/
${username}     standard_user
${password}     secret_sauce



*** Keywords ***
Open Login Page
    Open Browser    ${LOGIN_URL}    Chrome    options=add_argument("--incognito")
    Maximize Browser Window
    Title Should Be    Swag Labs
Name Login 
     Input Text    xpath=//*[@id="user-name"]   ${username}

Pass Login
    Input Text    xpath=//*[@id="password"]   ${password}
Click bt
    Click Element    id=login-button

Add krapao to kart
    Click Element    xpath=(//button[contains(@class,'btn_inventory') and normalize-space()='ADD TO CART'])[1]
    # Click Element    xpath=//button[normalize-space(.)="ADD TO CART"][1]
Add sauce lab bike light to kart
    Click Element    xpath=(//button[contains(@class,'btn_inventory') and normalize-space()='ADD TO CART'])[1]

add labs bolt T-shirt
    Click Element    xpath=(//button[contains(@class,'btn_inventory') and normalize-space()='ADD TO CART'])[1]
add Jacket
    Click Element    xpath=(//button[contains(@class,'btn_inventory') and normalize-space()='ADD TO CART'])[1]
add Onesie
    Click Element    xpath=(//button[contains(@class,'btn_inventory') and normalize-space()='ADD TO CART'])[1]
add T-shirt
    Click Element    xpath=(//button[contains(@class,'btn_inventory') and normalize-space()='ADD TO CART'])[1]

Roofmee A TO CART1
    Click Element    xpath=(//button[contains(@class,'btn_inventory') and normalize-space()='REMOVE'])[1]

Roofmee A TO CART3
    Click Element    xpath=(//button[contains(@class,'btn_inventory') and normalize-space()='REMOVE'])[2]     

Click cart si wa
    Click Element    xpath=//*[name()='svg' and (@data-icon='shopping-cart' or contains(@class,'fa-shopping-cart'))]

Click check out
   Click Element    css:a.btn_action.checkout_button

input 1st name
    Input Text    xpath=//*[@id="first-name"]   Stx

input surname
    Input Text    xpath=//*[@id="last-name"]   JYT
input zip code
    Input Text    xpath=//*[@id="postal-code"]   483666   

Cilck checkmate
    Click Element    xpath=//input[@type='submit' and @value='CONTINUE' and contains(@class,'cart_button')]


#Flow สำหรับยกเลิก
#Cilck cancel 
    #Click Element    partial link:CANCEL

Cilck checkmate2
    Click Link    partial link:FINISH




    
*** Test Cases ***
Open Web Page
    Open Login Page
    Name Login 
    Pass Login
    Click bt
    Add krapao to kart
    Add sauce lab bike light to kart
    add labs bolt T-shirt
    add Jacket
    add Onesie
    add T-shirt
    Roofmee A TO CART1
    Roofmee A TO CART3
    Click cart si wa
    Click check out
    input 1st name
    input surname
    input zip code
    Cilck checkmate
    #Cilck cancel 
    Cilck checkmate2
    Sleep    900s
    Close Browser