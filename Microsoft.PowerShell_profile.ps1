# Ctrl+V diferido: cargar PSReadLine acá cuesta ~170 ms al arrancar.
$null = Register-EngineEvent PowerShell.OnIdle -MaxTriggerCount 1 -Action {
    Remove-PSReadLineKeyHandler -Chord 'Ctrl+v'
}

# Init de starship cacheado; se regenera si starship.exe es más nuevo que el cache.
$__sx = "$HOME\.cache\starship-init.ps1"
$__bin = (Get-Command starship -CommandType Application -ErrorAction SilentlyContinue).Source
if ($__bin) {
    if (-not (Test-Path $__sx) -or (Get-Item $__bin).LastWriteTime -gt (Get-Item $__sx).LastWriteTime) {
        New-Item -ItemType Directory -Force (Split-Path $__sx) | Out-Null
        & $__bin init powershell --print-full-init | Set-Content $__sx
    }
    . $__sx
}
Remove-Variable __sx, __bin
