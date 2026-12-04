$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $RepoRoot

if (Get-Command py -ErrorAction SilentlyContinue) {
    function Invoke-Python([string[]]$ScriptArgs) {
        & py -3 @ScriptArgs
        if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    }
} elseif (Get-Command python3 -ErrorAction SilentlyContinue) {
    function Invoke-Python([string[]]$ScriptArgs) {
        & python3 @ScriptArgs
        if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    }
} elseif (Get-Command python -ErrorAction SilentlyContinue) {
    function Invoke-Python([string[]]$ScriptArgs) {
        & python @ScriptArgs
        if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    }
} else {
    throw "python not found."
}

$version = (Get-Content -Raw "VERSION").Trim()
if ($version -notmatch '^\d+\.\d+\.\d+(-[0-9A-Za-z.-]+)?$') {
    throw "Invalid VERSION format: '$version'"
}

New-Item -ItemType Directory -Force -Path "roms" | Out-Null

Invoke-Python @("src/gen_font.py")
Invoke-Python @("tools/font_editor/test_font_sync.py")

Invoke-Python @("-c", @"
font = open('roms/FONT.ROM', 'rb').read()
assert len(font) == 4096, f'FONT.ROM size mismatch: {len(font)}'
print('Build & verify OK: FONT.ROM (4096B), version $version')
"@)
