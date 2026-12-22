*** Settings ***
Documentation    Verify valid and rejected student insert operations.
Resource         ../Resources/database_keywords.robot
Suite Setup      Connect To Student Database
Suite Teardown   Disconnect From Student Database

*** Test Cases ***
Insert Valid Student And Verify It
    ${email}=    Set Variable    create.valid@example.com
    Clean Student By Email    ${email}
    ${id}=    Insert Student And Return ID    QA Student    ${email}    21
    Should Be True    ${id} > 0
    Verify Student Exists    ${id}
    ${rows}=    Retrieve Student By ID    ${id}
    Should Be Equal    ${rows[0][1]}    QA Student
    Should Be Equal    ${rows[0][2]}    ${email}
    Should Be Equal As Integers    ${rows[0][3]}    21
    Clean Student By Email    ${email}

Duplicate Email Is Rejected
    ${email}=    Set Variable    create.duplicate@example.com
    Clean Student By Email    ${email}
    Insert Student    First Student    ${email}    20
    Run Keyword And Expect Error    *    Insert Student    Second Student    ${email}    25
    ${rows}=    Retrieve Student By Email    ${email}
    Length Should Be    ${rows}    1
    Clean Student By Email    ${email}

Missing Name Is Rejected
    ${email}=    Set Variable    create.missing-name@example.com
    Clean Student By Email    ${email}
    Run Keyword And Expect Error    *    Execute SQL String    INSERT INTO students (name, email, age) VALUES (NULL, %s, 20)    parameters=${{('${email}',)}}
    ${rows}=    Retrieve Student By Email    ${email}
    Should Be Empty    ${rows}
    Clean Student By Email    ${email}

Age Below 18 Is Rejected
    ${email}=    Set Variable    create.invalid-age@example.com
    Clean Student By Email    ${email}
    Run Keyword And Expect Error    *    Insert Student    Young Student    ${email}    17
    ${rows}=    Retrieve Student By Email    ${email}
    Should Be Empty    ${rows}
    Clean Student By Email    ${email}

