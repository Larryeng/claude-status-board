<#
  claudetop installer for Windows. Needs nothing but Windows itself: it uses the C# compiler that ships with .NET Framework 4.

    irm https://raw.githubusercontent.com/Larryeng/claude-status-board/main/install.ps1 | iex      install or update
    .\install.ps1                                                                                   the same, from a clone
    .\install.ps1 -Uninstall                                                                        remove it
    .\install.ps1 -Force                                                                            replace a claudetop.exe this script did not make

  It writes one program, claudetop.exe, to %USERPROFILE%\.local\bin, and adds that folder to your own PATH if it is missing.
#>
param([switch]$Uninstall, [switch]$Force)

function Install-Claudetop {
    param([bool]$Remove, [bool]$Replace)
    $ErrorActionPreference = 'Stop'
    $source = 'https://raw.githubusercontent.com/Larryeng/claude-status-board/main/board/top.cs.txt'
    $bin    = Join-Path $HOME '.local\bin'
    $data   = Join-Path $HOME '.claude-board'
    $exe    = Join-Path $bin 'claudetop.exe'
    $mark   = Join-Path $data 'claudetop.txt'      # present when this project made claudetop.exe

    if ($Remove) {
        if ((Test-Path $exe) -and -not (Test-Path $mark) -and -not $Replace) { Write-Host "$exe was not made by this script. Use -Force to remove it anyway." -ForegroundColor Yellow; return }
        foreach ($f in $exe, "$exe.old", $mark, (Join-Path $data 'claudetop.ini')) { if (Test-Path $f) { Remove-Item $f -Force } }
        Write-Host 'claudetop is removed.'
        return
    }
    if ((Test-Path $exe) -and -not (Test-Path $mark) -and -not $Replace) { Write-Host "$exe already exists and was not made by this script. Use -Force to replace it." -ForegroundColor Yellow; return }

    $csc = @('Framework64', 'Framework') | ForEach-Object { Join-Path $env:WINDIR "Microsoft.NET\$_\v4.0.30319\csc.exe" } | Where-Object { Test-Path $_ } | Select-Object -First 1
    if (-not $csc) { Write-Host 'No C# compiler found. claudetop needs .NET Framework 4, which is part of Windows 10 and 11.' -ForegroundColor Red; return }

    $work = Join-Path ([IO.Path]::GetTempPath()) ('claudetop-' + [Guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Force $work, $bin, $data | Out-Null
    try {
        $cs = Join-Path $work 'top.cs'; $new = Join-Path $work 'claudetop.exe'
        $local = if ($PSScriptRoot) { Join-Path $PSScriptRoot 'board\top.cs.txt' } else { '' }
        if ($local -and (Test-Path $local)) { Copy-Item $local $cs }
        else {
            [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
            Invoke-WebRequest $source -OutFile $cs -UseBasicParsing
        }
        $says = & $csc /nologo /codepage:65001 /optimize+ /r:System.Core.dll /r:System.Web.Extensions.dll "/out:$new" $cs 2>&1
        if ($LASTEXITCODE -ne 0) { Write-Host ($says | Out-String) -ForegroundColor Red; return }
        if (Test-Path "$exe.old") { Remove-Item "$exe.old" -Force -ErrorAction SilentlyContinue }
        if (Test-Path $exe) { Move-Item $exe "$exe.old" -Force }     # a running program can be renamed, not overwritten
        Copy-Item $new $exe
        $version = [regex]::Match([IO.File]::ReadAllText($cs), 'const string Version = "(\d+)"').Groups[1].Value
        Set-Content -Path $mark -Value $version -Encoding Ascii
    } finally { Remove-Item $work -Recurse -Force -ErrorAction SilentlyContinue }

    & $exe --add-path
    Write-Host "Installed $exe" -ForegroundColor Green
    Write-Host 'Open a new terminal and type: claudetop'
}
Install-Claudetop -Remove $Uninstall.IsPresent -Replace $Force.IsPresent
