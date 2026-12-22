param(
    [switch]$SkipIfConfigured
)

$ErrorActionPreference = 'Stop'
$ProjectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $ProjectRoot

function Import-DotEnv {
    param([string]$Path)
    Get-Content $Path | ForEach-Object {
        if ($_ -match '^\s*([^#][^=]*)=(.*)$') {
            $name = $Matches[1].Trim()
            $value = $Matches[2].Trim()
            [Environment]::SetEnvironmentVariable($name, $value, 'Process')
        }
    }
}

if (-not (Test-Path .env)) {
    throw 'Missing .env file. Copy .env.example to .env and set DB_PASSWORD locally.'
}
Import-DotEnv .env

$psql = 'C:\Program Files\PostgreSQL\18\bin\psql.exe'
if (-not (Test-Path $psql)) {
    throw "PostgreSQL psql.exe was not found at $psql"
}

$env:PGPASSWORD = $env:DB_PASSWORD
$dbExists = & $psql -h $env:DB_HOST -p $env:DB_PORT -U $env:DB_USER -d postgres -tAc "SELECT 1 FROM pg_database WHERE datname='$($env:DB_NAME)'"
if ($LASTEXITCODE -ne 0) {
    throw 'Could not connect to PostgreSQL. Verify DB_PASSWORD and PostgreSQL service.'
}

if ($dbExists -ne '1') {
    & $psql -h $env:DB_HOST -p $env:DB_PORT -U $env:DB_USER -d postgres -c "CREATE DATABASE $($env:DB_NAME)"
    if ($LASTEXITCODE -ne 0) { throw 'Could not create student_db.' }
}

& $psql -h $env:DB_HOST -p $env:DB_PORT -U $env:DB_USER -d $env:DB_NAME -f 'SQL\create_tables.sql'
if ($LASTEXITCODE -ne 0) { throw 'Could not create the students table.' }
& $psql -h $env:DB_HOST -p $env:DB_PORT -U $env:DB_USER -d $env:DB_NAME -f 'SQL\sample_data.sql'
if ($LASTEXITCODE -ne 0) { throw 'Could not insert sample data.' }

Write-Output 'Database student_db and students table are ready.'
