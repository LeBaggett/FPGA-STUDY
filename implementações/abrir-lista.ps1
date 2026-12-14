param(
 [ValidateSet('00_maquinas','02_divisores_relogio','03_anel_palavra_comparador','04_teclado_ps2','06_video_vga','AP2_pwm_spwm')][string]$Lista,
 [ValidateSet('DE1','DE2')][string]$Kit = 'DE1',
 [ValidateSet('Mostrar','Compilar')][string]$Acao = 'Mostrar'
)
$ErrorActionPreference = 'Stop'
$raizLista = $PSScriptRoot.TrimEnd('\')
$letraLista = $null
foreach($letra in 'R','S','T','U','V','W','X','Y','Z') {
 $unidade = $letra + ':'
 $destino = (subst.exe | Where-Object { $_ -like "$unidade*" } | Select-Object -First 1)
 if($destino) {
  if($destino -like "*=> $raizLista") { $letraLista=$unidade; break }
 } else {
  subst.exe $unidade $raizLista | Out-Null
  if($LASTEXITCODE -eq 0) { $letraLista=$unidade; break }
 }
}
if(!$letraLista) { throw 'Nao ha unidade livre entre R e Z.' }
$arquivoProjeto = "$letraLista\$Lista\$Kit\topo.qpf"
Write-Host "Projeto $arquivoProjeto"
Write-Host "Fonte principal $letraLista\$Lista\$Kit\topo.vhd"
if($Acao -eq 'Compilar') {
 Push-Location "$letraLista\$Lista\$Kit"
 try {
  & 'C:\altera\13.0sp1\quartus\bin64\quartus_sh.exe' --flow compile topo
  if($LASTEXITCODE -ne 0) { throw 'Falha ao compilar.' }
 } finally { Pop-Location }
 Write-Host "SOF $letraLista\$Lista\$Kit\output_files\topo.sof"
}
