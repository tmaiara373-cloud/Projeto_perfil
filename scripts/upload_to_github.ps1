param(
    [string]$RepoUrl = 'https://github.com/tmaiara373-cloud/Programa-o-Mobile.git',
    [string]$CommitMessage = 'Initial commit',
    [switch]$InstallGit
)

function Ensure-Git {
    if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
        Write-Host "Git não encontrado."
        if ($InstallGit) {
            Write-Host "Tentando instalar Git via winget..."
            winget install --id Git.Git -e --source winget
            if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
                Write-Error "Instalação do Git falhou ou winget não está disponível. Instale Git manualmente: https://git-scm.com/downloads"
                exit 1
            }
        } else {
            Write-Error "Instale o Git primeiro (https://git-scm.com/downloads) ou execute o script com -InstallGit." 
            exit 1
        }
    }
}

function Run-GitCommand {
    param($Args)
    Write-Host "git $Args"
    & git $Args
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Comando git falhou: git $Args"
        exit $LASTEXITCODE
    }
}

Push-Location -ErrorAction Stop
try {
    Ensure-Git

    # inicializar repositório se necessário
    if (-not (Test-Path .git)) {
        Run-GitCommand 'init'
    } else {
        Write-Host ".git já existe — repositório inicializado"
    }

    Run-GitCommand 'add .'    

    # Commitar (pode falhar se não houver mudanças)
    $commitResult = & git commit -m "$CommitMessage" 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Commit pulado (provavelmente não há mudanças a commitar):"
        Write-Host $commitResult
    } else {
        Write-Host "Commit criado com sucesso."
    }

    Run-GitCommand 'branch -M main'

    # configurar remote
    $exists = $false
    try {
        $current = git remote get-url origin 2>$null
        if ($current) { $exists = $true }
    } catch {}

    if (-not $exists) {
        Run-GitCommand "remote add origin $RepoUrl"
    } else {
        Write-Host "Remote 'origin' já existe. Atualizando URL para $RepoUrl"
        Run-GitCommand "remote set-url origin $RepoUrl"
    }

    Write-Host "Fazendo push para origin/main... você poderá ser solicitado a fornecer credenciais (usuário e token/PAT)."
    & git push -u origin main
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Push falhou. Verifique credenciais e tente novamente."
        exit $LASTEXITCODE
    }

    Write-Host "Push realizado com sucesso."
} finally {
    Pop-Location
}
