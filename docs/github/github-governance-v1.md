# ConnectionCyberOS — GitHub Governance v1.0

**Status:** Oficial — aplica-se a todo repositório da organização `connectioncyberos`
**Repositório:** https://github.com/connectioncyberos/connectioncyberos
**Última atualização:** 2026-07-01

---

## 1. Objetivo

Definir como o repositório é protegido, como o trabalho flui entre branches, como issues/labels/milestones são organizados, como releases são versionadas e como o CI/CD valida cada mudança.

## 2. Padrão de Branches

```text
main       → produção / estável. Protegida. Nunca recebe commit direto.
develop    → integração contínua. Trabalho do dia a dia acontece aqui.
feature/*  → uma funcionalidade por branch, criada a partir de develop.
fix/*      → correção pontual, criada a partir de develop (ou main em hotfix).
hotfix/*   → correção urgente em produção, criada a partir de main.
release/*  → estabilização antes de promover develop -> main.
```

Fluxo padrão:

```text
feature/xyz -> PR -> develop -> (quando estável) PR -> main -> tag de release
```

Nomenclatura de branch: `tipo/descricao-curta-em-kebab-case` (ex.: `feature/project-registry-schema`).

## 3. Proteção da Branch `main`

Configurar em **Settings → Branches → Add branch ruleset** (ou *Branch protection rule* clássica), aplicado a `main`:

- [ ] Require a pull request before merging (mínimo 1 aprovação — mesmo sendo squad de 1 pessoa hoje, formaliza o hábito)
- [ ] Require status checks to pass before merging → selecionar o job `lint-and-typecheck` do `ci.yml`
- [ ] Require branches to be up to date before merging
- [ ] Require conversation resolution before merging
- [ ] Block force pushes
- [ ] Restrict deletions
- [ ] (Opcional, quando houver time) Require signed commits

`develop` recebe uma proteção mais leve: bloquear force-push e deleção, sem exigir PR obrigatório enquanto o time for de uma pessoa.

## 4. Pull Requests

- Um PR por funcionalidade/correção, pequeno e revisável.
- Título no padrão Conventional Commits (`feat: ...`, `fix: ...`).
- Descrição usa o template em `.github/PULL_REQUEST_TEMPLATE.md`.
- PR só é mergeado com CI verde.
- Squash merge é o padrão (mantém histórico da `main` linear e legível).

## 5. Issues

Template em `.github/ISSUE_TEMPLATE/` (bug e feature request como formulários estruturados).

Toda issue deve ter: label de tipo, label de prioridade e, quando aplicável, milestone.

## 6. Labels

Taxonomia oficial em `.github/labels.yml`:

```text
type: bug, feature, docs, chore, security, backup, performance
priority: p0-critical, p1-high, p2-medium, p3-low
status: triage, in-progress, blocked, ready-for-review
scope: devops, backend, frontend, database, infra
```

## 7. Milestones

Um milestone por Missão do Master Blueprint (ex.: "Missão 2 — Project Registry"). Toda issue/PR relevante é associada ao milestone da missão correspondente.

## 8. Releases e Versionamento

Versionamento semântico (`MAJOR.MINOR.PATCH`), tags no padrão `vX.Y.Z`.

```text
MAJOR → mudança incompatível na CDP (ex.: novo formato de config/paths.json)
MINOR → nova funcionalidade compatível (ex.: novo módulo do Backup Manager)
PATCH → correção de bug, ajuste de documentação, chore
```

Toda release parte de `main`, é criada via **Releases → Draft a new release**, com changelog copiado/gerado a partir de `CHANGELOG.md`.

## 9. CI/CD

`.github/workflows/ci.yml` roda em todo push/PR para `main`: `npm ci` → `lint` → `typecheck` → `build`. É o status check obrigatório da seção 3.

Próxima evolução (fora do escopo desta missão): workflow de deploy automático para Vercel ao mergear em `main`, e workflow de `backup: snapshot` disparado por schedule (cron) espelhando `backup-connectioncyberos.ps1`.

## 10. CODEOWNERS

`.github/CODEOWNERS` define revisores obrigatórios por área. Hoje aponta tudo para `@JoaquimMSCoelho`; deve ser expandido conforme o time cresce.

## 11. Checklist de Adoção

- [ ] Branch protection da `main` configurada (seção 3) — **ação manual no GitHub, não automatizável por aqui sem um conector de API conectado**
- [ ] Labels criadas a partir de `.github/labels.yml`
- [ ] Milestone da Missão 1 e Missão 2 criados
- [ ] `develop` definida como branch de trabalho padrão local (`git checkout develop`)
- [ ] Credential helper do Git restaurado (`git config --global credential.helper manager`)
