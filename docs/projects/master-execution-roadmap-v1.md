# ConnectionCyberOS — Master Execution Roadmap v1.0

## VaultMindOS: do zero ao primeiro deploy, sob a CDP

**Status:** Oficial — documento mestre de execução
**Papel assumido:** Chief Integrated Systems Architect + Dev Sênior Full Stack
**Base:** `docs/blueprint/origem-do-projeto-v1.md` (Entradas 1–5), Documento 002, Master Blueprint v1.0
**Início da execução:** 2026-07-02

---

## 1. Análise técnica

Todo o contexto necessário para planejar com segurança já existe: a arquitetura de performance do VaultMindOS (PWA modular, mobile-first, metas de Core Web Vitals), o roadmap original de 12 fases (repositório vazio → primeiro deploy), a linguagem visual de 5 pilares e a decisão de fundação CDP-first — tudo registrado em `origem-do-projeto-v1.md`.

Duas correções em relação ao roadmap original (Entrada 2) precisam ser feitas antes de codar, porque esse roadmap foi desenhado **antes** de o ConnectionCyberOS existir:

1. **A antiga Fase 1 (criar repositório GitHub manualmente) e parte da Fase 3 (mkdir manual das pastas) somem.** O ConnectionCyberOS já oferece isso pronto: repositório já existe e está protegido por Governance v1.0; a estrutura de pastas segue o padrão do Repository Bootstrap. Refazer manualmente seria regredir.
2. **O toolkit de backup do VaultMindOS (que motivou a criação da própria CDP, ver Entrada 4) precisava migrar para o padrão v2 antes de qualquer código de produto** — feito no Módulo 1 desta sessão.

Com isso, o roadmap de 12 fases original vira 13 módulos abaixo (Módulo 0 e 1 = fundação/migração; Módulos 2–12 = as 12 fases originais, na mesma ordem e com o mesmo conteúdo, apenas reconectadas às ferramentas da CDP).

## 2. Regra de trabalho (como este roadmap será executado)

Por instrução direta do fundador: **ordem extremamente cronológica, um módulo por vez, com passo a passo de validação ao final de cada um.** Isso significa, para cada módulo:

1. Só começa depois que o módulo anterior foi validado (ou explicitamente aprovado sem validação formal, a critério do fundador).
2. Ao terminar, este documento recebe o status do módulo atualizado e um checklist de validação é apresentado no chat.
3. O checklist mistura o que pode ser verificado por mim diretamente (arquivos, estrutura, GitHub público) com o que só o fundador pode confirmar (comandos que exigem terminal real, credenciais, ou o navegador).
4. Nenhum módulo avança para o próximo sem essa confirmação — mesmo que tecnicamente eu já tenha os arquivos prontos.

## 3. Sequência de Módulos

| Módulo | Nome | Status |
|---|---|---|
| 0 | Fundação CDP (ConnectionCyberOS) | ✅ Concluído |
| 1 | Migração do VaultMindOS para o padrão CDP | ✅ Concluído (2026-07-02) |
| 2 | Bootstrap do projeto Next.js (VaultMindOS) | ✅ Concluído (2026-07-02) |
| 3 | Estrutura de pastas do produto | ✅ Concluído (2026-07-02) |
| 4 | Supabase/PostgreSQL + schema inicial | ✅ Concluído (2026-07-02) |
| 5 | Autenticação | ✅ Concluído (2026-07-02) |
| 6 | Portal Público | ✅ Concluído (2026-07-02) |
| 7 | CMS Administrativo | ✅ Concluído (2026-07-02) |
| 8 | SEO Técnico | ✅ Concluído (2026-07-02) |
| 9 | Serviços Externos | ✅ Concluído (2026-07-02) |
| 10 | Deploy Vercel | ✅ Concluído (2026-07-03) |
| 11 | Cloudflare | ✅ Concluído (2026-07-03) |
| 12 | Validação Final do MVP | ✅ Concluído (2026-07-03) |

---

## Módulo 0 — Fundação CDP (ConnectionCyberOS)

**Status:** ✅ Concluído.

**Entregue:** Master Blueprint v1.0, Documento 002 + ADR-0001, `config/paths.json`, toolkit v2 (init/verify/backup/restore), Repository Bootstrap (`bootstrap-connectioncyberos.ps1`), skeleton Next.js, GitHub Governance v1.0 (branch protection documentada, PR/issue templates, labels, CODEOWNERS), repositório `connectioncyberos/connectioncyberos` live no GitHub.

**Checklist de validação (pendências manuais do fundador):**
- [ ] `git config --global credential.helper manager` (restaurar cache de credenciais)
- [ ] Branch protection da `main` aplicada em Settings → Branches (checklist na seção 3 do GitHub Governance v1.0)
- [ ] Labels aplicadas a partir de `.github/labels.yml`
- [ ] `git branch -r` confirmando `origin/main` e `origin/develop`

## Módulo 1 — Migração do VaultMindOS para o padrão CDP

**Status:** ✅ Concluído nesta sessão (2026-07-02).

**Entregue:**
- `C:\Projetos\vaultmindos\config\paths.json` (idêntico ao do ConnectionCyberOS — raiz compartilhada do ecossistema)
- `scripts/init-vaultmindos-folders.ps1`, `verify-vaultmindos.ps1`, `backup-vaultmindos.ps1`, `restore-vaultmindos.ps1` — todos v2, config-driven, com integridade, logs `AAAA/MM` por tipo e restauração multi-fonte (GitHub → OneDrive → HD → ZIP)
- Documento 002 e ADR-0001 copiados para `docs/devops/` e `docs/architecture-decisions/`
- Docs v1 (`backup-strategy-v1.md`, `github-backup-rules-v1.md`) marcados como superados, preservados como histórico
- `README-DEVOPS-TOOLKIT.md` atualizado para v2

**Checklist de validação (rodar no PowerShell, dentro de `C:\Projetos\vaultmindos`):**
```powershell
cd C:\Projetos\vaultmindos
Get-Content config\paths.json | ConvertFrom-Json   # não deve dar erro
.\scripts\verify-vaultmindos.ps1                     # todos os itens aplicáveis em [OK]
.\scripts\backup-vaultmindos.ps1 -DryRun              # simula sem tocar em nada
```
- [ ] `verify-vaultmindos.ps1` roda sem erro de sintaxe
- [ ] `backup-vaultmindos.ps1 -DryRun` roda sem erro de sintaxe
- [ ] `config/paths.json` é JSON válido
- [ ] Estrutura de pastas antiga (scripts v1) não foi perdida — histórico preservado nos `.md` marcados como superados

---

## Módulo 2 — Bootstrap do projeto Next.js (VaultMindOS)

**Status:** ✅ Concluído e validado em 2026-07-02 — `npm install`, `npm run dev` (tela conferida por screenshot), `npm run build` (compilado, 4 páginas estáticas), `npm run lint` (sem warnings) e `npm run typecheck` (sem erros) todos limpos.

**Objetivo:** sair de "pasta com toolkit" para "projeto Next.js real rodando localmente", já com os design tokens da Visual Language v1.0 (Entrada 3) embutidos desde o primeiro commit.

**Entregáveis:**
- `package.json`, `tsconfig.json`, `next.config.mjs`, `.eslintrc.json`, `.prettierrc`, Tailwind configurado
- `app/layout.tsx`, `app/page.tsx` mínimos
- Design tokens (escala de espaçamento `4/8/12/16/24/32/48/64/96/128`, tipografia, cor) como `lib/design-tokens.ts` ou `tailwind.config.ts`, já refletindo a gramática visual de 5 pilares
- Primeiro commit no padrão `chore: create initial Next.js project`

**Observação de execução:** como não há terminal real disponível neste ambiente para rodar `npx create-next-app`, os arquivos de configuração serão escritos diretamente (mesma técnica usada no Repository Bootstrap do ConnectionCyberOS) — o fundador só precisa rodar `npm install` e `npm run dev` localmente.

**Checklist de validação (a apresentar quando este módulo for entregue):**
- [ ] `npm install` sem erro
- [ ] `npm run dev` abre em `http://localhost:3000`
- [ ] `npm run build` sem erro
- [ ] `npm run lint` sem erro
- [ ] Página inicial carrega com os tokens visuais aplicados

## Módulo 3 — Estrutura de Pastas do Produto

**Entregáveis:** `app/ components/ lib/ services/ types/ hooks/` + subpastas (`components/ui, layout, content, admin, seo`; `lib/supabase, auth, seo, database, validation, permissions, utils`; `services/resend, stripe, redis, meilisearch, n8n, analytics`; `docs/database, seo, software, roadmap` já criadas — ver Módulo 1).

**Validação:** estrutura criada; projeto ainda roda localmente; sem erro de importação.

## Módulo 4 — Supabase/PostgreSQL

**Status:** ✅ Concluído e validado em 2026-07-02 — `npm run build`, `npm run lint`, `npm run typecheck` limpos; `/dev/db-check` retornou "Conexão OK" (HTTP 200); backup/push confirmado (commit `017a206`).

**Entregáveis:**
- Projeto Supabase `vaultmindos` criado pelo fundador; `NEXT_PUBLIC_SUPABASE_URL` e `NEXT_PUBLIC_SUPABASE_ANON_KEY` preenchidos em `.env.local` (`SUPABASE_SERVICE_ROLE_KEY` e `DATABASE_URL` deixados em branco — só o fundador preenche, nunca em chat)
- `@supabase/supabase-js` e `@supabase/ssr` adicionados ao `package.json`
- `lib/supabase/client.ts` (Client Components), `lib/supabase/server.ts` (Server Components/Route Handlers, cookies via `next/headers`), `lib/supabase/types.ts` (placeholder `Database`, TODO para `supabase gen types` quando o CLI estiver disponível)
- `docs/database/schema-v1.sql`: tabelas `users_profile, categories, tags, entities, articles, article_tags, article_entities, seo_metadata, internal_links, subscribers`, com FKs, índices e RLS habilitado em todas (leitura pública de conteúdo publicado, escrita de conteúdo adiada para o Módulo 7/CMS)
- `app/dev/db-check/page.tsx`: página de diagnóstico que roda uma query real (`categories`) via Server Component e mostra o status da conexão

**Validação (concluída):**
- [x] Schema aplicado no SQL Editor do Supabase
- [x] `npm install` trouxe `@supabase/ssr` e `@supabase/supabase-js`
- [x] `/dev/db-check` mostrou "Conexão OK", status 200
- [x] `npm run build` / `lint` / `typecheck` limpos
- [x] `backup-vaultmindos.ps1` commitou e enviou para o GitHub (`017a206`)

## Módulo 5 — Autenticação

**Status:** ✅ Concluído e validado em 2026-07-02 — login, logout, proteção de rota e bloqueio por papel confirmados; `npm run build/lint/typecheck` limpos; backup/push confirmado (commit `158df56`).

**Entregáveis:**
- `docs/database/auth-trigger-v1.sql`: trigger `on_auth_user_created` que cria automaticamente a linha em `users_profile` (role `subscriber` por padrão) a cada novo usuário do Supabase Auth
- `middleware.ts`: refresh de sessão via `@supabase/ssr` em toda request
- `lib/auth/session.ts`: `getCurrentUser()` (usa `auth.getUser()`, valida o JWT no servidor) + `CMS_ROLES`
- `app/login/page.tsx` + `app/login/actions.ts`: form nativo, Server Actions `signInAction`/`signOutAction`; autofill opcional em dev via `NEXT_PUBLIC_DEV_LOGIN_EMAIL`/`PASSWORD` no `.env.local` (gitignored, gated por `NODE_ENV !== "production"` — nunca hardcoded no código)
- `app/admin/page.tsx`: rota protegida — sem sessão → `/login`; role `subscriber` → "Acesso negado"; role em `admin/editor/author` → "Acesso liberado"; botão de logout

**Validação (concluída):**
- [x] Login com usuário `subscriber` (role padrão) mostrou "Acesso negado" em `/admin`
- [x] Promoção a `admin` via SQL + logout/login mostrou "Acesso liberado"
- [x] Acesso direto a `/admin` deslogado redirecionou para `/login`
- [x] `npm run build` / `lint` / `typecheck` limpos
- [x] `backup-vaultmindos.ps1` commitou e enviou para o GitHub (`158df56`)

**Nota de segurança (achado durante este módulo, corrigido em outro projeto):** o `igrejas-web-system-os` tinha uma lista `DEV_USERS` com credenciais de teste hardcoded no client component de login, sem gate de ambiente — corrigido envolvendo o array num ternário `NODE_ENV !== "production"`, que o minificador de produção elimina do bundle. O VaultMindOS já nasceu sem esse risco (autofill via env var gitignored, nunca no código-fonte).

## Módulo 6 — Portal Público

**Status:** ✅ Concluído e validado em 2026-07-02, construído sem parar a cada módulo (autorizado pelo fundador) — validado junto com os Módulos 7, 8 e 9 num checklist combinado.

**Entregáveis:**
- `docs/database/content-types-v1.sql` (coluna `content_type` em `articles`) e `docs/database/seed-content-v1.sql` (3 domínios, 2 clusters, 4 tags, 7 artigos de exemplo — um de cada `content_type` — com links internos e SEO parcial, pra validação ter conteúdo real)
- `lib/types/content.ts` + `lib/content/queries.ts`: camada de acesso a dados do portal (consultas em etapas simples, sem embeds aninhados do PostgREST, pra manter os tipos previsíveis sem precisar rodar o compilador)
- Componentes: `Header`, `Footer`, `Container`, `ArticleCard`, `CategoryCard` (reusado pra domínio e cluster), `Breadcrumb`, `RelatedArticles`, `NewsletterBox` (Server Action + `useFormState`, único componente do portal com `"use client"`), `CTABox`
- Rotas: `/` (reescrita), `/vault/[domain]`, `/vault/[domain]/[cluster]`, `/vault/[domain]/[cluster]/[slug]`, `/glossario` + `/glossario/[slug]`, `/reviews` + `/reviews/[slug]`, `/comparativos` + `/comparativos/[slug]`, `/roadmaps` + `/roadmaps/[slug]`, `/sobre`, `/contato` (com `ContactForm`, envio real no Módulo 9)
- Índices para os 4 tipos especiais (`/glossario`, `/reviews`, `/comparativos`, `/roadmaps`) foram adicionados além do que o roadmap original listava — sem eles o Header linkaria pra rotas inexistentes

**Checklist de validação (concluído):**
- [x] Home carrega, mostra domínios e artigos recentes
- [x] `/vault/inteligencia-artificial` mostra clusters e artigos
- [x] `/vault/inteligencia-artificial/llms/o-que-sao-llms` abre o artigo
- [x] `/glossario`, `/reviews`, `/comparativos`, `/roadmaps` (índice e um artigo de cada)
- [x] Newsletter (`NewsletterBox`) aceita e-mail e mostra confirmação
- [x] Layout conferido

## Módulo 7 — CMS Administrativo

**Status:** ✅ Concluído e validado em 2026-07-02.

**Entregáveis:**
- `docs/database/cms-write-policies-v1.sql`: função `is_cms_user()` + policies de escrita (RLS) pra `articles`, `categories`, `tags`, `entities`, `article_tags`, `article_entities`, `seo_metadata`, `internal_links` — sem isso o CMS não escreve nada, RLS nega por padrão
- `app/admin/layout.tsx`: gate de sessão/papel centralizado (antes vivia em `app/admin/page.tsx`, sozinho) + `AdminNav`
- `app/admin/page.tsx`: dashboard com contadores por status
- `/admin/artigos` (lista + excluir com confirmação), `/admin/artigos/novo`, `/admin/artigos/[id]/editar`, `app/admin/artigos/actions.ts` (create/update/delete; slug único com fallback pro erro 23505; slug auto-gerado do título quando em branco; sincroniza tags/clusters; upsert de SEO)
- `/admin/categorias`, `/admin/tags`: CRUD simples (sem tela de clusters/entities ainda — roadmap original não previa; gerenciar por SQL por enquanto)
- `/admin/seo`: visão geral de SEO title/description por artigo, sinalizando o que falta

**Checklist de validação (concluído):**
- [x] `docs/database/cms-write-policies-v1.sql` aplicada no Supabase
- [x] Criar artigo pelo CMS ("O que Mudou na IA em 2026...") e publicar — contador do dashboard foi de 7 para 8 publicados
- [x] Artigo publicado aparece no portal público
- [x] Criar categoria e tag pelo CMS
- [x] `/admin/seo` reflete os artigos com/sem SEO preenchido

## Módulo 8 — SEO Técnico

**Status:** ✅ Concluído e validado em 2026-07-02.

**Entregáveis:**
- `lib/seo/metadata.ts`: `buildArticleMetadata()` — title, description, canonical, Open Graph, Twitter Card, reusado pelas 5 rotas de artigo
- `lib/seo/schema.ts`: JSON-LD `Article` e `BreadcrumbList` (injetados via `ArticleDetail`, automático em toda página de artigo); `faqJsonLd()` pronto mas sem uso ainda (CMS não tem campo de FAQ)
- `app/sitemap.ts` e `app/robots.ts`: convenção nativa do Next.js — `/sitemap.xml` inclui páginas estáticas, domínios e todo artigo publicado; `/robots.txt` bloqueia `/admin`, `/login`, `/dev`
- `generateMetadata` adicionado em `/vault/[domain]`, `/vault/[domain]/[cluster]` e nas 4 páginas-índice (glossário/reviews/comparativos/roadmaps)

**Checklist de validação:**
- [x] `localhost:3000/sitemap.xml` e `/robots.txt` — confirmado via `npm run build` (rotas geradas: `/sitemap.xml`, `/robots.txt`)
- [x] `generateMetadata`/JSON-LD presentes no build de todas as páginas de artigo
- [ ] Validador de rich results (https://search.google.com/test/rich-results) — só dá pra testar depois do domínio estar público, fica pro Módulo 10/12

## Módulo 9 — Serviços Externos

**Status:** ✅ Concluído e validado em 2026-07-02.

**Entregáveis:**
- `services/resend/client.ts`, `stripe/client.ts`, `redis/client.ts`, `meilisearch/client.ts`, `n8n/client.ts` — wrappers via `fetch` nativo, **sem instalar SDK novo nenhum** (evita quebrar o build por dependência ausente); todos com `isXConfigured` e no-op seguro quando a env var não existe
- Variáveis novas documentadas em `.env.local` e já presentes em `.env.example`: `NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY`, `STRIPE_SECRET_KEY`, `STRIPE_WEBHOOK_SECRET`, `REDIS_URL`, `MEILISEARCH_HOST`, `MEILISEARCH_API_KEY`, `N8N_BASE_URL`, `N8N_WEBHOOK_SECRET`
- Integração real (best-effort, non-blocking) em dois pontos: `NewsletterBox`/`ContactForm` chamam `services/resend/client.ts`; publicar um artigo no CMS chama `services/n8n/client.ts` — ambos com `try/catch` silencioso, nunca travam o fluxo principal se a env var estiver vazia
- Stripe explicitamente com `CHECKOUT_ENABLED = false`

**Checklist de validação (concluído):**
- [x] `npm run build` limpo mesmo com todas as chaves do Módulo 9 em branco
- [x] Newsletter e formulário de contato testados sem `RESEND_API_KEY` (fallback correto, não quebrou)
- [ ] (Opcional, quando quiser envio real) Preencher `RESEND_API_KEY` de verdade

## Módulo 10 — Deploy Vercel

**Status:** ✅ Concluído e validado em 2026-07-03. `https://vaultmindos.vercel.app` no ar, deploy automático a cada push na `main` (integração GitHub→Vercel).

**Entregáveis:** conexão GitHub→Vercel; build command `npm run build` (padrão, sem ajuste); env vars configuradas no painel Vercel (`NEXT_PUBLIC_*` do Supabase + `NEXT_PUBLIC_SITE_URL` ajustada pra URL real — sem as chaves de dev-login nem segredos de serviços ainda não usados).

**Correções feitas durante a validação (dois bugs reais, achados só em produção):**
1. **RLS sem policy de leitura pública em `article_tags`/`article_entities`** — essas duas tabelas de ligação ganharam RLS habilitado no `schema-v1.sql` mas nunca uma policy de SELECT pra anônimo (só as demais tabelas ganharam). Efeito: todo link de artigo saía com cluster `"geral"` (fallback) em vez do cluster real, e clicar quebrava em 404. Corrigido em `docs/database/public-junction-read-v1.sql`.
2. **Cache de dados do Next.js em produção** — o App Router cacheia por padrão todo `fetch()` do lado do servidor; como o supabase-js usa `fetch` por baixo, as consultas ficavam presas no primeiro resultado buscado, ignorando mudanças no banco e até deploys novos (por isso o bug 1 parecia não sumir mesmo depois da correção). Corrigido em `lib/supabase/server.ts`, passando `cache: "no-store"` em todo fetch do cliente Supabase server-side.

**Checklist de validação (concluído):**
- [x] Deploy production funcionando — `https://vaultmindos.vercel.app` online
- [x] Build sem erro no ambiente da Vercel
- [x] `canonical` e links de artigo corretos após as duas correções (confirmado via fetch com cache-buster, já que o proxy de leitura also cacheava a resposta anterior)
- [ ] Deploy preview — não testado ainda (opcional pro MVP; qualquer push fora da `main` ou PR gera um automaticamente, sem configuração extra)

## Módulo 11 — Cloudflare

**Status:** ✅ Concluído e validado em 2026-07-03. `https://vaultmindos.com` e `https://www.vaultmindos.com` no ar, DNS gerenciado pela Cloudflare, apontando pra Vercel.

**Entregáveis:**
- Domínio `vaultmindos.com` (registrado na Hostinger) conectado à Cloudflare via fluxo "Connect" (não Transfer — registro continua na Hostinger, só o DNS passou a ser gerenciado pela Cloudflare)
- Nameservers da Hostinger trocados para `apollo.ns.cloudflare.com` / `miki.ns.cloudflare.com`; propagação confirmada (zona "Active" na Cloudflare)
- Registros de e-mail (2× MX, `_dmarc` e SPF via TXT) e autoconfig de cliente de e-mail (`autoconfig`, `autodiscover`, `hostingermail-a/b/c`) preservados como "DNS only" (sem proxy)
- Registros antigos de parking da Hostinger (A/AAAA apex, `www`, `ftp`) removidos
- `vaultmindos.com` e `www.vaultmindos.com` adicionados no projeto Vercel (`vaultmindos` → Settings → Domains); 2× CNAME criados na Cloudflare (`@` e `www` → `b2f787ad21338ac5.vercel-dns-017.com`), ambos como **DNS only** (proxy desativado — exigência da própria Vercel pra emitir o certificado SSL corretamente)
- `vaultmindos.com` configurado com redirect 308 automático para `www.vaultmindos.com` (padrão do domínio de produção)
- Cloudflare SSL/TLS mode = **Full**; **Always Use HTTPS** ativado em Edge Certificates
- `NEXT_PUBLIC_SITE_URL` atualizada na Vercel de `https://vaultmindos.vercel.app` para `https://vaultmindos.com`, seguida de redeploy

**Checklist de validação (concluído):**
- [x] `vaultmindos.com` e `www.vaultmindos.com` com "Valid Configuration" no painel da Vercel
- [x] `https://vaultmindos.com` abre com HTTPS válido
- [x] `https://www.vaultmindos.com` carrega o site em produção
- [x] `<link rel="canonical" href="https://vaultmindos.com"/>` confirmado no HTML — prova que a nova `NEXT_PUBLIC_SITE_URL` foi usada no build pós-redeploy
- [x] SSL/TLS mode = Full (evita loop de redirect com o HTTPS forçado da Vercel)
- [x] Always Use HTTPS ativado
- [x] Cache Level padrão mantido (sem "Cache Everything" — evita reintroduzir o bug de conteúdo desatualizado corrigido no Módulo 10)

## Módulo 12 — Validação Final do MVP

**Status:** ✅ Concluído e validado em 2026-07-03. Todos os 7 critérios de pronto confirmados — os 13 módulos do roadmap estão fechados.

**Critério de pronto (idêntico ao definido na Entrada 2):**
- [x] Administrador acessa o CMS (`vaultmindos.com/admin`, login real, dashboard com contadores)
- [x] Artigo criado e publicado pelo CMS (`ARTIGO TESTES`, id `cf4ca241...`)
- [x] Artigo aparece no portal público (home, domínio e cluster)
- [x] Página com metadados SEO (title, description, canonical, OG, Twitter Card, JSON-LD `Article`+`BreadcrumbList` confirmados via view-source)
- [x] Sitemap reconhece o artigo (`vaultmindos.com/sitemap.xml`, todas as URLs em `vaultmindos.com`)
- [x] Site online no domínio oficial (`https://vaultmindos.com`, HTTPS válido, `www` funcionando)
- [x] Projeto versionado no GitHub (`connectioncyberos/vaultmindos`, push mais recente `03bc939`)

**Bugs reais encontrados e corrigidos durante a validação (dados + código):**
1. **Dado incorreto em 2 artigos** — `ARTIGO TESTES` e `O que Mudou na IA em 2026` estavam gravados com `content_type = 'glossario'` e `category_id` apontando pra "Automação", divergindo do que a UI do CMS parecia sugerir (provável seleção errada nos dropdowns — "Automação" é a primeira opção em ordem alfabética, "Glossário" a segunda da lista de tipos). Efeito: os dois artigos sumiam da home ("Artigos recentes" filtra `content_type='artigo'`) e das páginas de domínio/cluster de Inteligência Artificial. Corrigido via `UPDATE` direto no SQL Editor do Supabase (`content_type` → `artigo`, `category_id` → Inteligência Artificial, cluster reatribuído a `article_entities`).
2. **`getRelatedArticles()` sem `attachPrimaryEntitySlug()`** (`lib/content/queries.ts`) — a seção "Conteúdo Relacionado" de toda página de artigo montava o link com o cluster real do artigo em vez do fallback `"geral"`, usado pelas demais consultas (home, sitemap, domínio). Como `"geral"` não é um cluster de verdade, o link levava a 404 (a rota `/vault/[domain]/[cluster]/[slug]` exige que o cluster bata com um cluster real do artigo). Corrigido chamando `attachPrimaryEntitySlug()` nos dois `return` de `getRelatedArticles()`, no mesmo padrão das outras consultas. Validado no build (`npm run build/lint/typecheck` limpos) e em produção (commit `03bc939`, HTML confirmado sem mais `/geral/` nos links de conteúdo relacionado).

---

## 4. Riscos e Mitigação (herdados da Entrada 2, ainda válidos)

Escopo crescer antes do MVP; banco complexo demais no início; CMS atrasando o lançamento; integrações externas bloqueando o deploy; falta de padrão editorial/slugs; SEO sem arquitetura consistente. Mitigação: lançar o núcleo funcional primeiro, separar módulos obrigatórios dos futuros, documentar decisões, validar cada módulo antes do próximo — este próprio documento é essa mitigação em prática.
