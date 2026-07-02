# ============================================================
# ConnectionCyberOS Repository Bootstrap v1.0
# Gera a estrutura-base oficial de qualquer projeto novo da
# ConnectionCyber, incluindo o DevOps Toolkit (init/verify/
# backup/restore) ja parametrizado e a documentacao minima.
#
# Uso:
#   .\scripts\bootstrap-connectioncyberos.ps1 -ProjectName "cybertreinaia" -ProjectDisplayName "CyberTreinaIA"
#
# Rodar sem parametros dentro do proprio ConnectionCyberOS
# apenas garante (idempotente) que a estrutura local esta completa.
# ============================================================

param(
    [string]$ProjectName = "connectioncyberos",
    [string]$ProjectDisplayName,
    [switch]$SkipInstall,
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"

if ([string]::IsNullOrWhiteSpace($ProjectDisplayName)) {
    $ProjectDisplayName = $ProjectName
}

$ScriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$CdpRoot = Split-Path -Parent $ScriptRoot
$ConfigPath = Join-Path $CdpRoot "config\paths.json"

if (!(Test-Path $ConfigPath)) {
    throw "config/paths.json nao encontrado em $ConfigPath. O ConnectionCyberOS precisa estar com a Missao 1 (Documento 002) concluida antes do Bootstrap."
}
$Config = Get-Content $ConfigPath -Raw | ConvertFrom-Json

$TargetRoot = Join-Path $Config.workspace $ProjectName
$IsSelf = ($TargetRoot -ieq $CdpRoot)

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "  ConnectionCyberOS | Repository Bootstrap v1.0" -ForegroundColor White
Write-Host "  Projeto alvo: $ProjectDisplayName" -ForegroundColor White
Write-Host "  Pasta: $TargetRoot" -ForegroundColor White
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""

if ($DryRun) {
    Write-Host "[DRY-RUN] Nenhum arquivo sera criado. Apenas simulando." -ForegroundColor DarkYellow
}

# ------------------------------------------------------------
# 1. Estrutura de pastas
# ------------------------------------------------------------
$FolderTree = @(
    "app", "components", "lib", "services", "scripts", "docs", "public", "types",
    "config", "logs", "backups",
    ".github\workflows",
    "docs\blueprint", "docs\devops", "docs\github", "docs\backup", "docs\security",
    "docs\database", "docs\infrastructure", "docs\projects", "docs\architecture-decisions"
)

foreach ($folder in $FolderTree) {
    $path = Join-Path $TargetRoot $folder
    if ($DryRun) {
        Write-Host "[DRY-RUN] Pasta: $path" -ForegroundColor DarkYellow
        continue
    }
    if (!(Test-Path $path)) {
        New-Item -ItemType Directory -Path $path -Force | Out-Null
        Write-Host "[OK] Pasta criada: $folder" -ForegroundColor Green
    } else {
        Write-Host "[OK] Ja existe: $folder" -ForegroundColor DarkGreen
    }
}

# ------------------------------------------------------------
# 2. config/paths.json (compartilhado — mesmo conteudo para todo projeto)
# ------------------------------------------------------------
$TargetConfigPath = Join-Path $TargetRoot "config\paths.json"
if (-not $DryRun -and -not (Test-Path $TargetConfigPath)) {
    Copy-Item $ConfigPath $TargetConfigPath
    Write-Host "[OK] config/paths.json copiado" -ForegroundColor Green
}

# ------------------------------------------------------------
# 3. DevOps Toolkit (init/verify/backup/restore) parametrizado
# ------------------------------------------------------------
if (-not $IsSelf) {
    $ToolkitKinds = @("init-connectioncyberos-folders", "verify-connectioncyberos", "backup-connectioncyberos", "restore-connectioncyberos")
    foreach ($sourceName in $ToolkitKinds) {
        $kind = ($sourceName -split "-")[0]
        $sourcePath = Join-Path $ScriptRoot "$sourceName.ps1"
        $targetName = $sourceName -replace "connectioncyberos", $ProjectName
        $targetPath = Join-Path $TargetRoot "scripts\$targetName.ps1"

        if (!(Test-Path $sourcePath)) {
            Write-Host "[AVISO] Template nao encontrado: $sourcePath" -ForegroundColor DarkYellow
            continue
        }

        if ($DryRun) {
            Write-Host "[DRY-RUN] Script: scripts/$targetName.ps1" -ForegroundColor DarkYellow
            continue
        }

        $content = Get-Content $sourcePath -Raw
        $content = $content -replace '\$ProjectName\s*=\s*"connectioncyberos"', "`$ProjectName = `"$ProjectName`""
        $content = $content -replace '\$ProjectDisplayName\s*=\s*"ConnectionCyberOS"', "`$ProjectDisplayName = `"$ProjectDisplayName`""
        $content = $content -replace 'connectioncyberos/connectioncyberos\.git', "$($Config.github.organization)/$ProjectName.git"

        Set-Content -Path $targetPath -Value $content -Encoding UTF8
        Write-Host "[OK] Script gerado: scripts/$targetName.ps1" -ForegroundColor Green
    }
} else {
    Write-Host "[INFO] Projeto alvo e o proprio ConnectionCyberOS — toolkit ja existe em scripts/." -ForegroundColor DarkGray
}

# ------------------------------------------------------------
# 4. Documentacao minima (nao sobrescreve o que ja existir)
# ------------------------------------------------------------
function New-FileIfMissing {
    param([string]$Path, [string]$Content)

    if ($DryRun) {
        Write-Host "[DRY-RUN] Arquivo: $Path" -ForegroundColor DarkYellow
        return
    }
    if (Test-Path $Path) {
        Write-Host "[OK] Ja existe: $(Split-Path -Leaf $Path)" -ForegroundColor DarkGreen
        return
    }
    Set-Content -Path $Path -Value $Content -Encoding UTF8
    Write-Host "[OK] Criado: $(Split-Path -Leaf $Path)" -ForegroundColor Green
}

$Gitignore = @"
node_modules
.next
out
build
dist
*.log
logs/*.log
.env
.env.local
.env.development.local
.env.test.local
.env.production.local
.vercel
.cache
.turbo
coverage
backups/
.DS_Store
Thumbs.db
"@

$EnvExample = @"
# $ProjectDisplayName — Environment Example
NEXT_PUBLIC_APP_NAME=$ProjectDisplayName
NEXT_PUBLIC_SITE_URL=http://localhost:3000
NEXT_PUBLIC_ENVIRONMENT=development

NEXT_PUBLIC_SUPABASE_URL=
NEXT_PUBLIC_SUPABASE_ANON_KEY=
SUPABASE_SERVICE_ROLE_KEY=
DATABASE_URL=

GITHUB_TOKEN=
VERCEL_TOKEN=

RESEND_API_KEY=
RESEND_FROM_EMAIL=

APP_SECRET=
CRON_SECRET=
"@

$ReadmeMd = @"
# $ProjectDisplayName

Projeto do ecossistema ConnectionCyber, gerado pelo ConnectionCyberOS Repository Bootstrap v1.0.

## Estrutura

Segue o padrao corporativo definido em ``docs/devops/repository-backup-foundation-v1.md`` (Documento 002) e ``docs/blueprint/master-blueprint-v1.md``.

## Primeiros passos

``````powershell
npm install
cp .env.example .env.local
npm run dev
``````

## Backup e restore

``````powershell
.\scripts\verify-$ProjectName.ps1
.\scripts\backup-$ProjectName.ps1
.\scripts\restore-$ProjectName.ps1 -Fonte Auto
``````
"@

$PackageJson = @"
{
  "name": "$ProjectName",
  "version": "0.1.0",
  "private": true,
  "scripts": {
    "dev": "next dev",
    "build": "next build",
    "start": "next start",
    "lint": "next lint",
    "typecheck": "tsc --noEmit"
  },
  "dependencies": {
    "next": "^14.2.0",
    "react": "^18.3.0",
    "react-dom": "^18.3.0"
  },
  "devDependencies": {
    "@types/node": "^20.11.0",
    "@types/react": "^18.3.0",
    "@types/react-dom": "^18.3.0",
    "eslint": "^8.57.0",
    "eslint-config-next": "^14.2.0",
    "prettier": "^3.2.0",
    "typescript": "^5.4.0"
  }
}
"@

New-FileIfMissing -Path (Join-Path $TargetRoot ".gitignore") -Content $Gitignore
New-FileIfMissing -Path (Join-Path $TargetRoot ".env.example") -Content $EnvExample
New-FileIfMissing -Path (Join-Path $TargetRoot "README.md") -Content $ReadmeMd
New-FileIfMissing -Path (Join-Path $TargetRoot "package.json") -Content $PackageJson

if (-not $IsSelf) {
    $BlueprintTemplateSource = Join-Path $CdpRoot "docs\blueprint\master-blueprint-v1.md"
    $BlueprintTemplateTarget = Join-Path $TargetRoot "docs\blueprint\master-blueprint-v1.md"
    if ((Test-Path $BlueprintTemplateSource) -and -not $DryRun -and -not (Test-Path $BlueprintTemplateTarget)) {
        $blueprintContent = (Get-Content $BlueprintTemplateSource -Raw) -replace '<preencher>', $ProjectDisplayName
        Set-Content -Path $BlueprintTemplateTarget -Value $blueprintContent -Encoding UTF8
        Write-Host "[OK] Criado: docs/blueprint/master-blueprint-v1.md" -ForegroundColor Green
    }

    $Doc002Source = Join-Path $CdpRoot "docs\devops\repository-backup-foundation-v1.md"
    $Doc002Target = Join-Path $TargetRoot "docs\devops\repository-backup-foundation-v1.md"
    if ((Test-Path $Doc002Source) -and -not $DryRun -and -not (Test-Path $Doc002Target)) {
        Copy-Item $Doc002Source $Doc002Target
        Write-Host "[OK] Copiado: docs/devops/repository-backup-foundation-v1.md (Documento 002)" -ForegroundColor Green
    }
}

# ------------------------------------------------------------
# 5. npm install (opcional)
# ------------------------------------------------------------
if (-not $DryRun -and -not $SkipInstall -and (Get-Command npm -ErrorAction SilentlyContinue)) {
    Write-Host ""
    Write-Host "[NPM] Instalando dependencias em $TargetRoot ..." -ForegroundColor Yellow
    Push-Location $TargetRoot
    try {
        npm install
        Write-Host "[OK] Dependencias instaladas." -ForegroundColor Green
    } catch {
        Write-Host "[AVISO] npm install falhou: $($_.Exception.Message)" -ForegroundColor DarkYellow
    } finally {
        Pop-Location
    }
}

Write-Host ""
Write-Host "============================================================" -ForegroundColor Green
Write-Host "  BOOTSTRAP CONCLUIDO | $ProjectDisplayName" -ForegroundColor Green
Write-Host "============================================================" -ForegroundColor Green
Write-Host ""
if (-not $IsSelf) {
    Write-Host "Proximo passo recomendado:" -ForegroundColor Cyan
    Write-Host "  cd `"$TargetRoot`"" -ForegroundColor White
    Write-Host "  .\scripts\init-$ProjectName.ps1" -ForegroundColor White
    Write-Host "  .\scripts\verify-$ProjectName.ps1" -ForegroundColor White
    Write-Host "  .\scripts\backup-$ProjectName.ps1 -DryRun" -ForegroundColor White
}
