*** Settings ***
Documentation    Verify deletion of existing and nonexistent students.
Resource         ../Resources/database_keywords.robot
Suite Setup      Connect To Student Database
Suite Teardown   Disconnect From Student Database

*** Test Cases ***
Delete Existing Student
    ${email}=    Set Variable    delete.valid@example.com
    Clean Student By Email    ${email}
    ${id}=    Insert Student And Return ID    Delete Student    ${email}    28
    Delete Student    ${id}
    Verify Student Does Not Exist    ${id}

Delete Nonexistent Student
    ${before}=    Query    SELECT COUNT(*) FROM students
    Delete Student    999999999
    ${after}=    Query    SELECT COUNT(*) FROM students
    Should Be Equal As Integers    ${before[0][0]}    ${after[0][0]}
