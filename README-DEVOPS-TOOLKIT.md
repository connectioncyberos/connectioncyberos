# ConnectionCyberOS DevOps Toolkit v2.0

Este pacote contém os scripts operacionais do ConnectionCyberOS — a Connection Developer Platform (CDP), fundação de engenharia e operação do ecossistema ConnectionCyber. Implementa o **Documento 002 — Repository & Backup Foundation v1.0** (estratégia 3-2-1+) e o **ADR-0001**.

## Arquivos

```text
config/paths.json                                    <- configuração central (sem caminhos fixos nos scripts)
scripts/init-connectioncyberos-folders.ps1
scripts/verify-connectioncyberos.ps1
scripts/backup-connectioncyberos.ps1
scripts/restore-connectioncyberos.ps1
docs/blueprint/connectioncyberos-master-blueprint-v1.md
docs/devops/repository-backup-foundation-v1.md         <- Documento 002
docs/architecture-decisions/adr-0001-backup-versioning-strategy.md
.gitignore
.env.example
```

## Configuração central

Todos os scripts leem `config/paths.json` para descobrir os caminhos de workspace, OneDrive, HD externo e snapshots, além das listas de exclusão e tipos de commit. Para apontar para outro disco externo ou outra conta OneDrive, basta editar esse arquivo — nenhum script precisa mudar.

## Primeira execução

```powershell
cd C:\Projetos\connectioncyberos
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
.\scripts\init-connectioncyberos-folders.ps1
.\scripts\verify-connectioncyberos.ps1
.\scripts\backup-connectioncyberos.ps1 -DryRun
.\scripts\backup-connectioncyberos.ps1
```

## Restauração

```powershell
.\scripts\restore-connectioncyberos.ps1                 # Auto: GitHub -> OneDrive -> HD -> ZIP
.\scripts\restore-connectioncyberos.ps1 -Fonte GitHub
.\scripts\restore-connectioncyberos.ps1 -Fonte OneDrive
.\scripts\restore-connectioncyberos.ps1 -Fonte Externo
.\scripts\restore-connectioncyberos.ps1 -Fonte Zip
```

## Logs

Estrutura por ano/mês, um arquivo por tipo de operação, nunca apagados automaticamente:

```text
logs/AAAA/MM/backup.log
logs/AAAA/MM/restore.log
logs/AAAA/MM/git.log
logs/AAAA/MM/deploy.log
logs/AAAA/MM/health.log
```

## Repositório oficial

```text
https://github.com/connectioncyberos/connectioncyberos.git
```

## Relação com o VaultMindOS

Este toolkit v2 (config central + logs AAAA/MM + restore multi-fonte) é a versão de referência da CDP. O toolkit v1 já em produção em `C:\Projetos\vaultmindos\scripts` deve migrar para este mesmo padrão na Missão 5 do Master Blueprint (VaultMindOS operando sob a CDP), evitando duas implementações divergentes do mesmo Backup Manager.
