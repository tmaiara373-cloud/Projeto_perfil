param(
    [string]$RepoUrl = 'https://github.com/tmaiara373-cloud/Programa-o-Mobile.git',
    [string]$CommitMessage = 'Initial commit'
)

# Verificar se Git está instalado
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Error "Git não encontrado. Instale Git de https://git-scm.com/downloads"
    exit 1
}

try {
    Push-Location -ErrorAction Stop

    # Inicializar repositório se necessário
    if (-not (Test-Path .git)) {
        Write-Host "Inicializando repositório Git..."
        git init
        if ($LASTEXITCODE -ne 0) {
            Write-Error "Falha ao inicializar repositório"
            exit 1
        }
    }
    else {
        Write-Host ".git já existe - repositório já inicializado"
    }

    # Adicionar todos os arquivos
    Write-Host "Adicionando arquivos..."
    git add .
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Falha ao adicionar arquivos"
        exit 1
    }

    # Fazer commit (pode falhar se não houver mudanças)
    Write-Host "Criando commit..."
    git commit -m "$CommitMessage" 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Commit criado com sucesso"
    }
    else {
        Write-Host "Commit pulado (provavelmente não há mudanças)"
    }

    # Renomear branch para main
    Write-Host "Configurando branch main..."
    git branch -M main
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Falha ao configurar branch"
        exit 1
    }

    # Configurar remote
    $remoteExists = git remote get-url origin 2>$null
    if ($remoteExists) {
        Write-Host "Remote já existe. Atualizando URL..."
        git remote set-url origin $RepoUrl
    }
    else {
        Write-Host "Adicionando remote origin..."
        git remote add origin $RepoUrl
    }

    if ($LASTEXITCODE -ne 0) {
        Write-Error "Falha ao configurar remote"
        exit 1
    }

    # Fazer push
    Write-Host "Fazendo push para GitHub... você pode ser solicitado a fornecer credenciais"
    git push -u origin main
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Sucesso! Projeto enviado para GitHub." -ForegroundColor Green
    }
    else {
        Write-Error "Push falhou. Verifique suas credenciais e tente novamente."
        exit 1
    }
}
finally {
    Pop-Location
}
