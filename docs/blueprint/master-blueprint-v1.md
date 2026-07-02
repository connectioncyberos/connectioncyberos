# Master Blueprint v1.0 — Template Genérico

> Este arquivo é o **template genérico** usado por `scripts/bootstrap-connectioncyberos.ps1` ao criar qualquer novo projeto do ecossistema ConnectionCyber. Ele é copiado para `docs/blueprint/master-blueprint-v1.md` no novo projeto e deve ser preenchido pelo time responsável.
>
> Para o blueprint **completo e específico do próprio ConnectionCyberOS**, ver `docs/blueprint/connectioncyberos-master-blueprint-v1.md`.

## 1. Identidade do Projeto

| Campo | Valor |
|---|---|
| Nome | `<preencher>` |
| Empresa | ConnectionCyber |
| Pasta local oficial | `C:\Projetos\<preencher>` |
| Função principal | `<preencher>` |

## 2. Objetivo

`<preencher — problema que o projeto resolve e para quem>`

## 3. Stack

Por padrão, todo projeto ConnectionCyber herda a stack oficial da CDP (ver blueprint do ConnectionCyberOS, seção 7): Next.js, TypeScript, Supabase, PostgreSQL, Vercel, Cloudflare, Resend, Stripe, Redis, Meilisearch, n8n. Ajustar apenas se houver justificativa técnica registrada em ADR.

## 4. Governança

Este projeto segue obrigatoriamente:

- `docs/devops/repository-backup-foundation-v1.md` (Documento 002 — backup e versionamento);
- as regras de commit e segurança da ConnectionCyber;
- o registro no Project Registry do ConnectionCyberOS.

## 5. Roadmap

| Missão | Descrição | Status |
|---|---|---|
| Missão 0 | Fundação (este blueprint) | ⏳ |
| Missão 1 | Backup e repositório GitHub | ⏳ |
| Missão 2 | `<preencher>` | ⏳ |
