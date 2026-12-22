*** Settings ***
Documentation    Verify name and email updates and nonexistent ID behavior.
Resource         ../Resources/database_keywords.robot
Suite Setup      Connect To Student Database
Suite Teardown   Disconnect From Student Database

*** Test Cases ***
Update Student Name
    ${email}=    Set Variable    update.name@example.com
    Clean Student By Email    ${email}
    ${id}=    Insert Student And Return ID    Old Name    ${email}    26
    Update Student Name    ${id}    New Name
    ${rows}=    Retrieve Student By ID    ${id}
    Should Be Equal    ${rows[0][1]}    New Name
    Clean Student By Email    ${email}

Update Student Email
    ${old_email}=    Set Variable    update.old@example.com
    ${new_email}=    Set Variable    update.new@example.com
    Clean Student By Email    ${old_email}
    Clean Student By Email    ${new_email}
    ${id}=    Insert Student And Return ID    Email Updater    ${old_email}    27
    Update Student Email    ${id}    ${new_email}
    ${old_rows}=    Retrieve Student By Email    ${old_email}
    ${new_rows}=    Retrieve Student By Email    ${new_email}
    Should Be Empty    ${old_rows}
    Length Should Be    ${new_rows}    1
    Clean Student By Email    ${new_email}

Update Nonexistent Student Does Not Modify Records
    ${before}=    Query    SELECT COUNT(*) FROM students
    Update Student Name    999999999    Unrelated Change
    ${after}=    Query    SELECT COUNT(*) FROM students
    Should Be Equal As Integers    ${before[0][0]}    ${after[0][0]}

