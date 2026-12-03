<#
  Instala o Recorta para o usuário atual (sem precisar de administrador).

  Uso:
      powershell -ExecutionPolicy Bypass -File instalar.ps1

  Desinstalar:
      powershell -ExecutionPolicy Bypass -File instalar.ps1 -Desinstalar
#>
param(
    [switch]$Desinstalar
)

$ErrorActionPreference = 'Stop'
$Destino = Join-Path $env:LOCALAPPDATA 'Programs\Recorta'
$ChaveUninstall = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\Recorta'
$Publisher = '1155dosilicon'
$AtalhoMenu = Join-Path ([Environment]::GetFolderPath('Programs')) 'Recorta.lnk'

if ($Desinstalar) {
    Get-Process Recorta -ErrorAction SilentlyContinue | Stop-Process -Force
    Start-Sleep -Milliseconds 500
    Remove-Item $AtalhoMenu -ErrorAction SilentlyContinue
    if (Test-Path $ChaveUninstall) { Remove-Item $ChaveUninstall -Recurse -Force -ErrorAction SilentlyContinue }
    if (Test-Path $Destino) { Remove-Item $Destino -Recurse -Force }
    Write-Output 'Recorta desinstalado.'
    return
}

$Aqui = $PSScriptRoot
$pronto = Join-Path $Aqui 'Recorta.exe'
if (Test-Path $pronto) {
    $origem = $pronto
    Write-Output 'Usando o Recorta.exe do pacote.'
} else {
    Write-Output 'Compilando Recorta.exe...'
    $logBuild = Join-Path $env:TEMP 'recorta_build.log'
    $p = Start-Process cargo -NoNewWindow -Wait -PassThru -WorkingDirectory $Aqui `
            -RedirectStandardError $logBuild -ArgumentList @('build', '--release')
    $compilado = Join-Path $Aqui 'target\release\recorta.exe'
    if ($p.ExitCode -ne 0 -or -not (Test-Path $compilado)) {
        Get-Content $logBuild -Tail 15
        throw "Falha ao compilar (log: $logBuild)"
    }
    $origem = $compilado
}

Get-Process Recorta -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep -Milliseconds 300

New-Item -ItemType Directory -Force $Destino | Out-Null
$exeFinal = Join-Path $Destino 'Recorta.exe'
Copy-Item $origem $exeFinal -Force
$scriptDesinstalar = Join-Path $Destino 'desinstalar.ps1'
Copy-Item $PSCommandPath $scriptDesinstalar -Force

# Atalho no Menu Iniciar
$ws = New-Object -ComObject WScript.Shell
$lnk = $ws.CreateShortcut($AtalhoMenu)
$lnk.TargetPath = $exeFinal
$lnk.WorkingDirectory = $Destino
$lnk.IconLocation = "$exeFinal,0"
$lnk.Description = 'Recorta - editor de imagens'
$lnk.Save()

# Registro em Programas e Recursos / Aplicativos Instalados (HKCU)
$versao = (Get-Item $exeFinal).VersionInfo.ProductVersion
New-Item -Path $ChaveUninstall -Force | Out-Null
Set-ItemProperty -Path $ChaveUninstall -Name 'DisplayName' -Value 'Recorta'
if ($versao) { Set-ItemProperty -Path $ChaveUninstall -Name 'DisplayVersion' -Value $versao }
Set-ItemProperty -Path $ChaveUninstall -Name 'Publisher' -Value $Publisher
Set-ItemProperty -Path $ChaveUninstall -Name 'DisplayIcon' -Value "`"$exeFinal`",0"
Set-ItemProperty -Path $ChaveUninstall -Name 'InstallLocation' -Value $Destino
Set-ItemProperty -Path $ChaveUninstall -Name 'UninstallString' -Value "powershell.exe -NoProfile -ExecutionPolicy Bypass -File `"$scriptDesinstalar`" -Desinstalar"
Set-ItemProperty -Path $ChaveUninstall -Name 'NoModify' -Type DWord -Value 1
Set-ItemProperty -Path $ChaveUninstall -Name 'NoRepair' -Type DWord -Value 1

Write-Output "Recorta instalado em $Destino e registrado em Programas e Recursos ($Publisher)."
