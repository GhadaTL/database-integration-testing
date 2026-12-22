*** Settings ***
Documentation    Verify retrieval by identity and email, plus missing-record behavior.
Resource         ../Resources/database_keywords.robot
Suite Setup      Connect To Student Database
Suite Teardown   Disconnect From Student Database

*** Test Cases ***
Retrieve Existing Student By ID
    ${email}=    Set Variable    read.id@example.com
    Clean Student By Email    ${email}
    ${id}=    Insert Student And Return ID    Read Student    ${email}    24
    ${rows}=    Retrieve Student By ID    ${id}
    Length Should Be    ${rows}    1
    Should Be Equal As Integers    ${rows[0][0]}    ${id}
    Clean Student By Email    ${email}

Retrieve Existing Student By Email
    ${email}=    Set Variable    read.email@example.com
    Clean Student By Email    ${email}
    ${id}=    Insert Student And Return ID    Email Reader    ${email}    23
    ${rows}=    Retrieve Student By Email    ${email}
    Length Should Be    ${rows}    1
    Should Be Equal    ${rows[0][1]}    Email Reader
    Should Be Equal As Integers    ${rows[0][3]}    23
    Clean Student By Email    ${email}

Nonexistent Student Returns No Records
    ${rows}=    Retrieve Student By Email    missing.never.exists@example.com
    Should Be Empty    ${rows}

