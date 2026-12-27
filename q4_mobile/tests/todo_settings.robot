*** Settings ***
Resource          ../resources/common.resource
Test Setup        Open Todo App
Test Teardown     Close Todo App

*** Test Cases ***
TC16 About screen shows author and version
    Open Menu Item    About
    Wait Until Page Contains    Made by Avjinder    ${TIMEOUT}
    Page Should Contain Element    id=${PKG}:id/aboutVersionTextView

TC17 Night mode can be turned on
    Open Menu Item    Settings
    Wait Until Page Contains    Night mode is off    ${TIMEOUT}
    Click Element    xpath=//*[@text="Night Mode"]
    Wait Until Page Contains    Night mode is on    ${TIMEOUT}
