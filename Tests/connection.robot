*** Settings ***
Documentation    Verify the PostgreSQL connection and basic connectivity.
Resource         ../Resources/database_keywords.robot
Suite Setup      Connect To Student Database
Suite Teardown   Disconnect From Student Database

*** Test Cases ***
Connection Can Execute Select One
    ${rows}=    Query    SELECT 1
    Should Be Equal As Integers    ${rows[0][0]}    1

