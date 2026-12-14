param(
    [ValidateSet('DE1','DE2')][string]$Kit = 'DE1',
    [ValidateSet('Compilar','Simular','Testar','Mapear')][string]$Acao = 'Mapear',
    [string]$Altera = 'C:\altera\13.0sp1'
)
$ErrorActionPreference = 'Stop'
# O Quartus antigo recusa caminhos com acentos. Nunca substitua uma unidade ocupada.
$raiz = $PSScriptRoot.TrimEnd('\')
$drive = $null
$marca = [guid]::NewGuid().ToString() + '.tmp'
$arquivo = Join-Path $raiz $marca
New-Item -ItemType File -Path $arquivo | Out-Null
try {
    foreach ($letra in 'Q','R','S','T','U','V','W','X','Y','Z') {
        $nome = $letra + ':'
        if (Test-Path "$nome\$marca") { $drive = $nome; break }
        if (!(Test-Path "$nome\")) {
            subst.exe $nome $raiz
            if ($LASTEXITCODE -eq 0) { $drive = $nome; break }
        }
    }
} finally { Remove-Item -LiteralPath $arquivo }
if (!$drive) { throw 'Sem unidade livre entre Q e Z.' }
Write-Host "Projetos em $drive\"
$bin = Join-Path $Altera 'quartus\bin64'
Push-Location "$drive\$Kit"
try {
    switch ($Acao) {
        'Compilar' {
            & "$bin\quartus_sh.exe" --flow compile integrador
            if ($LASTEXITCODE -ne 0) { throw 'Erro de compilacao.' }
        }
        { @('Simular','Testar') -contains $_ } {
            Set-Location "$drive\sim"
            & "$Altera\modelsim_ase\win32aloem\vsim.exe" -c -do $(if ($Acao -eq 'Testar') { 'prova.do' } else { 'testar.do' })
            if ($LASTEXITCODE -ne 0) { throw 'Falha na simulacao.' }
        }
    }
} finally { Pop-Location }



