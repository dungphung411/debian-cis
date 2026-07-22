$rootPath = (Get-Location).Path

$lvl1Path = Join-Path $rootPath "lvl1"
$lvl2Path = Join-Path $rootPath "lvl2"
$lvl3Path = Join-Path $rootPath "lvl3"

New-Item -ItemType Directory -Force -Path $lvl1Path | Out-Null
New-Item -ItemType Directory -Force -Path $lvl2Path | Out-Null
New-Item -ItemType Directory -Force -Path $lvl3Path | Out-Null

Get-ChildItem -Path $rootPath -Filter *.sh -File | ForEach-Object {
    $file = $_
    $content = Get-Content $file.FullName -Raw

    if ($content -match 'HARDENING_LEVEL\s*=\s*1') {
        Move-Item $file.FullName -Destination $lvl1Path -Force
    }
    elseif ($content -match 'HARDENING_LEVEL\s*=\s*2') {
        Move-Item $file.FullName -Destination $lvl2Path -Force
    }
    elseif ($content -match 'HARDENING_LEVEL\s*=\s*3') {
        Move-Item $file.FullName -Destination $lvl3Path -Force
    }
}