*** Settings ***
Documentation    Shared database settings. Passwords come from environment variables.

*** Variables ***
${DB_HOST}       %{DB_HOST=localhost}
${DB_PORT}       %{DB_PORT=5432}
${DB_NAME}       %{DB_NAME=student_db}
${DB_USER}       %{DB_USER=postgres}
${DB_PASSWORD}   %{DB_PASSWORD}

