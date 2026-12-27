*** Settings ***
Resource          ../resources/common.resource
Test Setup        Open Todo App
Test Teardown     Close Todo App

*** Test Cases ***
TC12 Enabling reminder shows date and time
    Open New Todo Screen
    Dismiss Keyboard
    Click Element    ${SWITCH_REMIND}
    Wait Until Element Is Visible    ${INPUT_DATE}    ${TIMEOUT}
    Element Should Be Visible    ${INPUT_TIME}
    Element Should Contain Text    ${TXT_REMINDER}    Reminder set for

TC13 Todo with reminder shows time in list
    Open New Todo Screen
    Input Text    ${INPUT_TITLE}    Meeting
    Dismiss Keyboard
    Click Element    ${SWITCH_REMIND}
    Wait Until Element Is Visible    ${INPUT_DATE}    ${TIMEOUT}
    Save Todo
    Wait Until Todo Is Listed    Meeting
    Element Should Be Visible    ${ITEM_TIME}

TC14 Disabling reminder removes it from todo
    Open New Todo Screen
    Input Text    ${INPUT_TITLE}    No reminder
    Dismiss Keyboard
    Click Element    ${SWITCH_REMIND}
    Wait Until Element Is Visible    ${INPUT_DATE}    ${TIMEOUT}
    Dismiss Keyboard
    Click Element    ${SWITCH_REMIND}
    Save Todo
    Wait Until Todo Is Listed    No reminder
    Page Should Not Contain Element    ${ITEM_TIME}

TC15 Copy to clipboard
    Open New Todo Screen
    Input Text    ${INPUT_TITLE}    Copy title
    Input Text    ${INPUT_DESC}    Copy description
    Dismiss Keyboard
    Click Element    ${BTN_COPY}
    ${encoded}=    Execute Script    mobile: getClipboard
    ${text}=    Evaluate    base64.b64decode($encoded).decode()    modules=base64
    Should Contain    ${text}    Title : Copy title
    Should Contain    ${text}    Description : Copy description
