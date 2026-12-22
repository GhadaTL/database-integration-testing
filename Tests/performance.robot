*** Settings ***
Documentation    Log basic local operation timings without invented thresholds.
Resource         ../Resources/database_keywords.robot
Suite Setup      Connect To Student Database
Suite Teardown   Disconnect From Student Database

*** Test Cases ***
Measure Select Insert And Update
    ${email}=    Set Variable    performance@example.com
    Clean Student By Email    ${email}

    ${start}=    Evaluate    time.perf_counter()    modules=time
    ${rows}=    Query    SELECT 1
    ${elapsed}=    Evaluate    time.perf_counter() - ${start}    modules=time
    Log    SELECT 1 elapsed: ${elapsed} seconds    console=True

    ${start}=    Evaluate    time.perf_counter()    modules=time
    ${id}=    Insert Student And Return ID    Performance Student    ${email}    32
    ${elapsed}=    Evaluate    time.perf_counter() - ${start}    modules=time
    Log    INSERT elapsed: ${elapsed} seconds    console=True

    ${start}=    Evaluate    time.perf_counter()    modules=time
    Update Student Name    ${id}    Performance Updated
    ${elapsed}=    Evaluate    time.perf_counter() - ${start}    modules=time
    Log    UPDATE elapsed: ${elapsed} seconds    console=True

    Clean Student By Email    ${email}
