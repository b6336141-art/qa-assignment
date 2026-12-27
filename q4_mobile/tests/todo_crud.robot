*** Settings ***
Resource          ../resources/common.resource
Test Setup        Open Todo App
Test Teardown     Close Todo App

*** Test Cases ***
TC01 Empty state is shown on first launch
    Page Should Contain Element    ${EMPTY_TEXT}

TC02 Add todo with title only
    Add Todo    Buy milk
    Page Should Not Contain Element    ${EMPTY_TEXT}

TC03 Add todo with title and description
    Add Todo    Pay bills    Electricity and water
    Click Element    ${ITEM_TITLE}
    Wait Until Element Is Visible    ${INPUT_DESC}    ${TIMEOUT}
    Element Text Should Be    ${INPUT_DESC}    Electricity and water

TC04 Empty title is rejected
    Open New Todo Screen
    Save Todo
    # ยังอยู่หน้าเดิม และเมื่อปิดแล้วต้องไม่มีรายการใหม่
    Page Should Contain Element    ${INPUT_TITLE}
    Click Element    ${BTN_CLOSE}
    Wait Until Element Is Visible    ${EMPTY_TEXT}    ${TIMEOUT}

TC05 First letter of title is capitalized
    Open New Todo Screen
    Input Text    ${INPUT_TITLE}    water plants
    Save Todo
    Wait Until Todo Is Listed    Water plants

TC06 Title is limited to 30 characters
    Open New Todo Screen
    Input Text    ${INPUT_TITLE}    ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789
    Element Text Should Be    ${INPUT_TITLE}    ABCDEFGHIJKLMNOPQRSTUVWXYZ0123

TC07 Close button discards new todo
    Open New Todo Screen
    Input Text    ${INPUT_TITLE}    Draft item
    Click Element    ${BTN_CLOSE}
    Wait Until Element Is Visible    ${EMPTY_TEXT}    ${TIMEOUT}

TC08 Edit existing todo
    Add Todo    Old title
    Click Element    ${ITEM_TITLE}
    Wait Until Element Is Visible    ${INPUT_TITLE}    ${TIMEOUT}
    # Input Text ต่อท้ายข้อความเดิม จึงต้องลบก่อน
    Clear Text    ${INPUT_TITLE}
    Input Text    ${INPUT_TITLE}    New title
    Save Todo
    Wait Until Todo Is Listed    New title
    Todo Should Not Be Listed    Old title

TC09 Swipe deletes todo
    Add Todo    Remove me
    Swipe Todo Away    Remove me
    Todo Should Not Be Listed    Remove me
    Wait Until Element Is Visible    ${EMPTY_TEXT}    ${TIMEOUT}

TC10 Undo restores deleted todo
    Add Todo    Keep me
    Swipe Todo Away    Keep me
    Wait Until Element Is Visible    xpath=//*[@text="UNDO" or @text="Undo"]    ${TIMEOUT}
    Click Element    xpath=//*[@text="UNDO" or @text="Undo"]
    Wait Until Todo Is Listed    Keep me

TC11 Todo persists after app restart
    Add Todo    Persist me
    # ส่งแอปไป background เพื่อให้ onPause บันทึกข้อมูลก่อนปิด
    Background Application    2
    Terminate Application    ${PKG}
    Activate Application    ${PKG}
    Wait Until Todo Is Listed    Persist me
