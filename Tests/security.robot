*** Settings ***
Documentation    Safe educational checks for parameterized SQL and existing-record integrity.
Resource         ../Resources/database_keywords.robot
Suite Setup      Connect To Student Database
Suite Teardown   Disconnect From Student Database

*** Test Cases ***
SQL Injection Like String Is Treated As Data
    ${email}=    Set Variable    security'; DROP TABLE students; --
    Clean Student By Email    ${email}
    ${id}=    Insert Student And Return ID    Injection Test    ${email}    33
    ${rows}=    Retrieve Student By Email    ${email}
    Length Should Be    ${rows}    1
    Table Must Exist    students
    ${count}=    Query    SELECT COUNT(*) FROM students
    Should Be True    ${count[0][0]} >= 0
    Clean Student By Email    ${email}

Parameterized Read Does Not Change Database
    ${email}=    Set Variable    security.read@example.com
    Clean Student By Email    ${email}
    ${id}=    Insert Student And Return ID    Parameter Student    ${email}    34
    ${before}=    Query    SELECT COUNT(*) FROM students
    ${rows}=    Retrieve Student By Email    ${email}
    ${after}=    Query    SELECT COUNT(*) FROM students
    Length Should Be    ${rows}    1
    Should Be Equal As Integers    ${before[0][0]}    ${after[0][0]}
    Clean Student By Email    ${email}
