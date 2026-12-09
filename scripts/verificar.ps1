# Kit de economia de tokens: diagnóstico no Windows. Só lê; não instala nem altera nada.
# Uso: powershell -ExecutionPolicy Bypass -File scripts\verificar.ps1

function Ok($t)    { Write-Host "  [OK]    $t" -ForegroundColor Green }
function Falta($t) { Write-Host "  [FALTA] $t" -ForegroundColor Yellow }
function Aviso($t) { Write-Host "  [AVISO] $t" -ForegroundColor DarkYellow }
function Tem($c)   { [bool](Get-Command $c -ErrorAction SilentlyContinue) }
function Versao([string]$c, [string]$a) { try { (& $c $a 2>$null | Select-Object -First 1) } catch { '' } }

$claudeDir = Join-Path $env:USERPROFILE '.claude'
$plugins   = Join-Path $claudeDir 'plugins'
$settings  = Join-Path $claudeDir 'settings.json'
function Plugin($nome) {
  if (-not (Test-Path $plugins)) { return $false }
  [bool](Get-ChildItem $plugins -Recurse -Filter *.json -ErrorAction SilentlyContinue |
    Select-String -Pattern $nome -SimpleMatch -List -ErrorAction SilentlyContinue)
}

Write-Host '== Base'
Write-Host "  Sistema: Windows $([Environment]::OSVersion.Version)"
if (Tem node)   { Ok "Node $(Versao node --version)" } else { Falta 'Node.js (claude-mem precisa de 20.19+ ou 22.12+)' }
if (Tem python) { Ok "$(Versao python --version)" } elseif (Tem py) { Ok "$(Versao py --version)" } else { Falta 'Python (Headroom 3.11+, SkillSpector 3.12/3.13)' }
if (Tem uv)     { Ok "uv $(Versao uv --version)" } else { Aviso 'uv não encontrado (opcional, facilita Headroom e SkillSpector)' }
if (Tem claude) { Ok "Claude Code $(Versao claude --version)" } else { Aviso 'Claude Code não encontrado no PATH' }

Write-Host '== Ferramentas'
if (Tem npx) { Ok 'ccusage: roda com npx (nada a instalar)' } else { Falta 'ccusage: precisa do npx (Node.js)' }

if (Tem rtk) {
  & rtk gain *> $null
  if ($LASTEXITCODE -eq 0) { Ok "RTK $(Versao rtk --version)" }
  else { Aviso "existe um 'rtk', mas 'rtk gain' falhou: provavelmente é o Rust Type Kit, não o Rust Token Killer" }
  if ((Test-Path $settings) -and (Select-String -Path $settings -Pattern 'rtk' -SimpleMatch -Quiet)) { Ok 'RTK: gancho registrado no Claude Code' }
  else { Aviso "RTK: gancho não encontrado no settings.json (rode 'rtk init -g')" }
  if (Get-Command bash -ErrorAction SilentlyContinue) {
    $rtkBash = & bash -lc 'command -v rtk' 2>$null
    if ($LASTEXITCODE -eq 0 -and $rtkBash) { Ok 'RTK: encontrado pelo bash (ganchos do agente)' }
    else { Aviso "RTK: o bash não acha o rtk, e os ganchos vão falhar com 'rtk: command not found'. Feche e abra o editor e o terminal; se continuar, coloque no PATH do bash a pasta $(Split-Path (Get-Command rtk).Source)" }
  }
} else { Falta 'RTK' }
if (-not (Tem rg)) { Aviso 'ripgrep não encontrado (o RTK recomenda: winget install BurntSushi.ripgrep.MSVC)' }

if (Tem headroom) { Ok "Headroom $(Versao headroom --version)" } else { Falta 'Headroom' }
$beacon = [Environment]::GetEnvironmentVariable('HEADROOM_BEACON','User')
$dnt    = [Environment]::GetEnvironmentVariable('DO_NOT_TRACK','User')
if ($beacon -eq 'off' -or $dnt -eq '1' -or $env:HEADROOM_BEACON -eq 'off' -or $env:DO_NOT_TRACK -eq '1') { Ok 'Headroom: sinal anônimo desligado' }
else { Aviso 'Headroom: sinal anônimo ligado (defina HEADROOM_BEACON=off)' }

if (Plugin 'ponytail') { Ok 'Ponytail (plugin do Claude Code)' } else { Falta 'Ponytail' }
if ((Plugin 'claude-mem') -or (Test-Path (Join-Path $env:USERPROFILE '.claude-mem'))) {
  Ok 'claude-mem'
  $autoOff = ($env:CLAUDE_CODE_DISABLE_AUTO_MEMORY -eq '1') -or ((Test-Path $settings) -and (Select-String -Path $settings -Pattern '"autoMemoryEnabled"\s*:\s*false' -Quiet))
  if ($autoOff) { Ok 'Memória nativa do Claude Code desligada (uma memória só)' }
  else { Aviso 'Memória nativa do Claude Code (Auto-memory) ligada junto com o claude-mem: desligue em /memory -> Auto-memory -> off' }
} else { Falta 'claude-mem' }

if (Tem skillspector) { Ok "SkillSpector $(Versao skillspector --version)" } else { Falta 'SkillSpector' }

Write-Host ''
Write-Host 'Nada foi alterado. Mostre este resultado para a IA seguir o AGENTS.md.'
