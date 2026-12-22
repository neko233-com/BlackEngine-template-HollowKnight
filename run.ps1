#requires -Version 7.7
[CmdletBinding()]
param(
    [ValidateSet('play','replay','smoke','verify','shots','draw-time','display','editor','editor-check','sound-check')][string]$Mode = 'play',
    [switch]$Prepare,
    [ValidateRange(10,86400)][int]$Seconds = 600
)
$ErrorActionPreference = 'Stop'
$engine = Join-Path $PSScriptRoot '../BlackEngine'
. (Join-Path $engine 'scripts/guard.ps1')
$wang = Get-Wang
$oldHome = $env:WANG_HOME
$extension = if ($IsWindows) { '.exe' } else { '' }
Push-Location $PSScriptRoot
try {
    $plan = & (Join-Path $engine 'tools/project-graph.ps1') -Project $PSScriptRoot
    & (Join-Path $engine 'tools/read-scene.ps1') $plan.MainScene | Out-Null
    if ($Mode -eq 'verify') {
        Invoke-BeProcess $wang @('check','src/main.wang') 60
        foreach ($test in 'tests/World.test.wang','tests/Combat.test.wang','tests/Composition.test.wang','tests/Session.test.wang','tests/Camera.test.wang') {
            Invoke-BeProcess $wang @('test',$test) 90
            Invoke-BeProcess $wang @('test',$test,'--native') 120
        }
    }
    if ($Mode -eq 'draw-time') {
        Invoke-BeProcess $wang @('build-bin','tests/DrawTime.wang','--backend','native','--no-plugins','-o','build/draw') 180
        Invoke-BeProcess (Join-Path $PSScriptRoot "build/draw/lantern-vault$extension") @() 90
        return
    }
    if ($Mode -in 'verify','shots') {
        [void][IO.Directory]::CreateDirectory((Join-Path $PSScriptRoot 'build/shots'))
        Invoke-BeProcess $wang @('build-bin','src/main.wang','--backend','native','--no-plugins','-o','build/bin') 180
        Invoke-BeProcess (Join-Path $PSScriptRoot "build/bin/lantern-vault$extension") @() 90
        return
    }

    if ($Mode -eq 'editor-check') {
        [void][IO.Directory]::CreateDirectory((Join-Path $PSScriptRoot 'build/shots'))
        Invoke-BeProcess $wang @('build-bin','Editor/SceneCheck.wang','--backend','native','--no-plugins','-o','build/scenecheck') 120
        Invoke-BeProcess (Join-Path $PSScriptRoot "build/scenecheck/lantern-vault$extension") @() 30
    }
    . (Join-Path $engine 'tools/resolve-gui.ps1')
    $window = Join-Path $PSScriptRoot 'window'
    Set-Location $window
    $localHome = Join-Path $window 'build/wang-home'
    if ($Prepare -or (Test-Path (Join-Path $localHome '.verified'))) { $env:WANG_HOME = $localHome }
    if ($Prepare) {
        # Only update a disposable probe. Verify the resolved tag against the committed lock.
        [void][IO.Directory]::CreateDirectory($localHome)
        $lease = New-BeRunCache
        try {
            $probe = $lease.FullName
            Copy-Item -LiteralPath 'wang.toml' -Destination $probe
            [void][IO.Directory]::CreateDirectory((Join-Path $probe 'src'))
            Set-Content -LiteralPath (Join-Path $probe 'src/main.wang') -Value 'fn main() {}'
            Invoke-BeProcess $wang @('get','--update',$probe) 180
            [void](Get-BeGuiRoot -Editor $window)
            Set-Content -LiteralPath (Join-Path $localHome '.verified') -Value 'wang-gui v0.4.0'
        } finally {
            Close-BeRunCache $lease
        }
    } elseif (!(Test-Path (Join-Path $localHome '.verified')) -and !$env:WANG_HOME) {
        Write-Verbose 'Using default Wang cache. Run with -Prepare if gui v0.4.0 is missing.'
    }
    [void](Get-BeGuiRoot -Editor $window)
    if ($Mode -in 'display','sound-check') {
        Invoke-BeProcess $wang @('build-bin','src/DisplayProof.wang','--backend','native','--no-plugins','-o','build/display') 180
        $options = @()
        if ($Mode -eq 'sound-check') { $options = @('--sound') }
        Invoke-BeProcess (Join-Path $window "build/display/hollowknight-window$extension") $options 90
        return
    }
    Invoke-BeProcess $wang @('build-bin','src/main.wang','--backend','native','--no-plugins','-o','build/bin') 180
    Set-Location $PSScriptRoot
    $argv = @()
    if ($Mode -ne 'play') { $argv = @("--$Mode") }
    if ($Mode -notin 'play','editor') { $Seconds = [Math]::Min($Seconds, 90) }
    Invoke-BeProcess (Join-Path $window "build/bin/hollowknight-window$extension") $argv $Seconds
} finally {
    $env:WANG_HOME = $oldHome
    Pop-Location
}
