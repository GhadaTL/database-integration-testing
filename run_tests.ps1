param(
    [string]$Suite = 'Tests/',
    [string]$Test = ''
)

$ErrorActionPreference = 'Stop'
$ProjectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $ProjectRoot

function Import-DotEnv {
    param([string]$Path)
    Get-Content $Path | ForEach-Object {
        if ($_ -match '^\s*([^#][^=]*)=(.*)$') {
            [Environment]::SetEnvironmentVariable($Matches[1].Trim(), $Matches[2].Trim(), 'Process')
        }
    }
}

if (-not (Test-Path .env)) {
    throw 'Missing .env file. Copy .env.example to .env and set DB_PASSWORD locally.'
}
Import-DotEnv .env

if ($Test) {
    & .\venv\Scripts\robot.exe --outputdir Results --test $Test $Suite
} else {
    & .\venv\Scripts\robot.exe --outputdir Results $Suite
}
exit $LASTEXITCODE
