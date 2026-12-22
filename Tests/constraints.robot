*** Settings ***
Documentation    Verify PostgreSQL primary key, uniqueness, NOT NULL, and CHECK constraints.
Resource         ../Resources/database_keywords.robot
Suite Setup      Connect To Student Database
Suite Teardown   Disconnect From Student Database

*** Test Cases ***
Primary Key Is Unique
    ${email}=    Set Variable    constraints.primary@example.com
    Clean Student By Email    ${email}
    ${id}=    Insert Student And Return ID    PK Student    ${email}    21
    ${count}=    Query    SELECT COUNT(*) FROM students WHERE id = %s    parameters=${{($id,) }}
    Should Be Equal As Integers    ${count[0][0]}    1
    Clean Student By Email    ${email}

Email Uniqueness Is Enforced
    ${email}=    Set Variable    constraints.email@example.com
    Clean Student By Email    ${email}
    Insert Student    Email One    ${email}    22
    Run Keyword And Expect Error    *    Insert Student    Email Two    ${email}    23
    Clean Student By Email    ${email}

Name Not Null Is Enforced
    ${email}=    Set Variable    constraints.name@example.com
    Clean Student By Email    ${email}
    ${null_value}=    Evaluate    None
    Run Keyword And Expect Error    *    Insert Student    ${null_value}    ${email}    24
    Clean Student By Email    ${email}

Age Check Is Enforced
    ${email}=    Set Variable    constraints.age@example.com
    Clean Student By Email    ${email}
    Run Keyword And Expect Error    *    Execute SQL String    INSERT INTO students (name, email, age) VALUES (%s, %s, %s)    parameters=${{('Age Student', '${email}', 10)}}
    ${rows}=    Retrieve Student By Email    ${email}
    Should Be Empty    ${rows}
    Clean Student By Email    ${email}
