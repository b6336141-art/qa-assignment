*** Settings ***
Library     AppiumLibrary

*** Variables ***
${REMOTE_URL}     http://127.0.0.1:4723
${APP}            ${CURDIR}${/}..${/}apps${/}app-debug.apk
${DEVICE}         emulator-5554
# applicationId (ใช้กับ resource-id) ต่างจาก Java package (ใช้กับ activity)
${PKG}            com.avjindersinghsekhon.minimaltodo
${ACTIVITY}       com.example.avjindersinghsekhon.minimaltodo.Main.MainActivity
${TIMEOUT}        10s

${FAB_ADD}        id=${PKG}:id/addToDoItemFAB
${INPUT_TITLE}    id=${PKG}:id/userToDoEditText
${INPUT_DESC}     id=${PKG}:id/userToDoDescription
${BTN_SAVE}       id=${PKG}:id/makeToDoFloatingActionButton
${SWITCH_REMIND}  id=${PKG}:id/toDoHasDateSwitchCompat
${TXT_REMINDER}   id=${PKG}:id/newToDoDateTimeReminderTextView
${INPUT_DATE}     id=${PKG}:id/newTodoDateEditText
${INPUT_TIME}     id=${PKG}:id/newTodoTimeEditText
${BTN_COPY}       id=${PKG}:id/copyclipboard
${ITEM_TITLE}     id=${PKG}:id/toDoListItemTextview
${ITEM_TIME}      id=${PKG}:id/todoListItemTimeTextView
${EMPTY_TEXT}     xpath=//*[@text="You don't have any todos"]
${BTN_CLOSE}      accessibility_id=Navigate up
${MENU_MORE}      accessibility_id=More options

*** Keywords ***
Open Todo App
    # noReset=false ล้างข้อมูลแอปก่อนทุกเทสต์ ทำให้แต่ละเคสไม่ขึ้นต่อกัน
    Open Application    ${REMOTE_URL}    platformName=Android    automationName=UiAutomator2
    ...    deviceName=${DEVICE}    udid=${DEVICE}    app=${APP}    appPackage=${PKG}
    ...    appActivity=${ACTIVITY}    noReset=${False}    autoGrantPermissions=${True}
    Wait Until Element Is Visible    ${FAB_ADD}    ${TIMEOUT}

Close Todo App
    Run Keyword If Test Failed    Capture Page Screenshot
    Close Application

Open New Todo Screen
    Click Element    ${FAB_ADD}
    Wait Until Element Is Visible    ${INPUT_TITLE}    ${TIMEOUT}

Save Todo
    Click Element    ${BTN_SAVE}

Add Todo
    [Arguments]    ${title}    ${description}=${EMPTY}
    Open New Todo Screen
    Input Text    ${INPUT_TITLE}    ${title}
    Input Text    ${INPUT_DESC}    ${description}
    Save Todo
    Wait Until Todo Is Listed    ${title}

Todo Locator
    [Arguments]    ${title}
    RETURN    xpath=//*[@resource-id="${PKG}:id/toDoListItemTextview" and @text="${title}"]

Wait Until Todo Is Listed
    [Arguments]    ${title}
    ${locator}=    Todo Locator    ${title}
    Wait Until Element Is Visible    ${locator}    ${TIMEOUT}

Todo Should Not Be Listed
    [Arguments]    ${title}
    ${locator}=    Todo Locator    ${title}
    Wait Until Page Does Not Contain Element    ${locator}    ${TIMEOUT}

Swipe Todo Away
    [Arguments]    ${title}
    ${locator}=    Todo Locator    ${title}
    ${pos}=    Get Element Location    ${locator}
    ${width}=    Get Window Width
    ${end_x}=    Evaluate    int(${width} * 0.95)
    # ขยับลงจากขอบบนของข้อความเล็กน้อย ให้จุดเริ่มอยู่ในรายการแน่นอน
    ${y}=    Evaluate    int(${pos}[y]) + 10
    Swipe    start_x=${pos}[x]    start_y=${y}    end_x=${end_x}    end_y=${y}    duration=500ms

Open Menu Item
    [Arguments]    ${name}
    Click Element    ${MENU_MORE}
    Wait Until Element Is Visible    xpath=//*[@text="${name}"]    ${TIMEOUT}
    Click Element    xpath=//*[@text="${name}"]

Dismiss Keyboard
    Run Keyword And Ignore Error    Hide Keyboard
