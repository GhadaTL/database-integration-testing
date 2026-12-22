*** Settings ***
Documentation    Demonstrate explicit COMMIT and ROLLBACK behavior.
Resource         ../Resources/database_keywords.robot
Suite Setup      Connect To Student Database
Suite Teardown   Disconnect From Student Database

*** Test Cases ***
Commit Persists Insert
    ${email}=    Set Variable    transaction.commit@example.com
    Clean Student By Email    ${email}
    Execute SQL String    BEGIN    no_transaction=True
    @{parameters}=    Create List    Commit Student    ${email}    30
    Execute SQL String    INSERT INTO students (name, email, age) VALUES (%s, %s, %s)    no_transaction=True    parameters=${parameters}
    Execute SQL String    COMMIT    no_transaction=True
    ${rows}=    Retrieve Student By Email    ${email}
    Length Should Be    ${rows}    1
    Clean Student By Email    ${email}

Rollback Removes Insert
    ${email}=    Set Variable    transaction.rollback@example.com
    Clean Student By Email    ${email}
    Execute SQL String    BEGIN    no_transaction=True
    @{parameters}=    Create List    Rollback Student    ${email}    31
    Execute SQL String    INSERT INTO students (name, email, age) VALUES (%s, %s, %s)    no_transaction=True    parameters=${parameters}
    Execute SQL String    ROLLBACK    no_transaction=True
    ${rows}=    Retrieve Student By Email    ${email}
    Should Be Empty    ${rows}
