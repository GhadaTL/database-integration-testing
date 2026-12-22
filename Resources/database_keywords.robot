*** Settings ***
Documentation    Reusable PostgreSQL keywords for the Student Management Database project.
Library          DatabaseLibrary
Library          OperatingSystem
Resource         common_variables.robot

*** Keywords ***
Connect To Student Database
    [Documentation]    Connect to PostgreSQL using a parameterized, local configuration.
    Connect To Database    psycopg2    ${DB_NAME}    ${DB_USER}    ${DB_PASSWORD}    ${DB_HOST}    ${DB_PORT}
    Set Logging Query Results    False

Disconnect From Student Database
    [Documentation]    Close the active PostgreSQL connection.
    Disconnect From Database

Insert Student
    [Arguments]    ${name}    ${email}    ${age}
    [Documentation]    Insert a student using bound parameters.
    @{parameters}=    Create List    ${name}    ${email}    ${age}
    Execute SQL String    INSERT INTO students (name, email, age) VALUES (%s, %s, %s)    parameters=${parameters}

Insert Student And Return ID
    [Arguments]    ${name}    ${email}    ${age}
    [Documentation]    Insert a student and return the generated identity value.
    @{parameters}=    Create List    ${name}    ${email}    ${age}
    ${rows}=    Query    INSERT INTO students (name, email, age) VALUES (%s, %s, %s) RETURNING id    parameters=${parameters}
    RETURN    ${rows[0][0]}

Retrieve Student By ID
    [Arguments]    ${student_id}
    @{parameters}=    Create List    ${student_id}
    ${rows}=    Query    SELECT id, name, email, age FROM students WHERE id = %s    parameters=${parameters}
    RETURN    ${rows}

Retrieve Student By Email
    [Arguments]    ${email}
    @{parameters}=    Create List    ${email}
    ${rows}=    Query    SELECT id, name, email, age FROM students WHERE email = %s    parameters=${parameters}
    RETURN    ${rows}

Update Student Name
    [Arguments]    ${student_id}    ${new_name}
    @{parameters}=    Create List    ${new_name}    ${student_id}
    Execute SQL String    UPDATE students SET name = %s WHERE id = %s    parameters=${parameters}

Update Student Email
    [Arguments]    ${student_id}    ${new_email}
    @{parameters}=    Create List    ${new_email}    ${student_id}
    Execute SQL String    UPDATE students SET email = %s WHERE id = %s    parameters=${parameters}

Delete Student
    [Arguments]    ${student_id}
    @{parameters}=    Create List    ${student_id}
    Execute SQL String    DELETE FROM students WHERE id = %s    parameters=${parameters}

Verify Student Exists
    [Arguments]    ${student_id}
    @{parameters}=    Create List    ${student_id}
    ${count}=    Row Count    SELECT * FROM students WHERE id = %s    parameters=${parameters}
    Should Be Equal As Integers    ${count}    1

Verify Student Does Not Exist
    [Arguments]    ${student_id}
    @{parameters}=    Create List    ${student_id}
    ${count}=    Row Count    SELECT * FROM students WHERE id = %s    parameters=${parameters}
    Should Be Equal As Integers    ${count}    0

Clean Student By Email
    [Arguments]    ${email}
    @{parameters}=    Create List    ${email}
    Execute SQL String    DELETE FROM students WHERE email = %s    parameters=${parameters}

