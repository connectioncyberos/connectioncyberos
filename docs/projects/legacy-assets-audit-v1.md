# ConnectionCyberOS — Legacy Assets Audit v1.0

**Status:** Em andamento — registro cumulativo, atualizado a cada pasta avaliada
**Objetivo:** Registrar formalmente a análise técnica de pastas/projetos legados (OneDrive, Downloads, backups antigos) encontrados fora do fluxo oficial do ConnectionCyberOS, e a decisão sobre o que é relevante reaproveitar nos projetos ativos (VaultMindOS e outros). Cada entrada documenta: o que a pasta é, principais achados técnicos, e a decisão (reaproveitar / descartar / aguardar).

---

## Registro por pasta

### 1. `C:\Users\joaqu\OneDrive\Projetos\vaultmindos-OLD2`

**Data da análise:** 2026-07-03
**O que é:** Protótipo anterior do VaultMindOS, sem relação de código com o VaultMindOS atual (Next.js/Supabase). Implementa um assistente conversacional interno chamado **CyberTreinaIA**: upload de documento (PDF/DOCX/TXT) + chat sobre o conteúdo via Google Gemini.

**Stack:** Frontend React 19 + Vite (SPA de arquivo único, sem roteamento). Backend Python/Flask + `google-generativeai` (modelo `gemini-2.0-flash-exp`). `chromadb` instalado mas não usado — o RAG (busca por embeddings) planejado nos checkpoints nunca foi implementado; o "contexto" é o texto inteiro do arquivo injetado no prompt.

**Achados críticos:**
- Estado da aplicação (`conhecimento_atual`, `nome_arquivo_atual`) é global no processo Flask — não é por sessão/usuário; dois usuários simultâneos se sobrescrevem.
- Sem autenticação em nenhum endpoint (`/health`, `/api/upload`, `/api/chat`); CORS aberto.
- Upload salva `arquivo.filename` sem sanitização (risco de path traversal); `debug=True` no Flask em código que parece de produção.
- Frontend com URL da API hardcoded (`http://localhost:5000`), não deployável sem editar código.
- Documentação (whitepaper, checkpoints) descreve o projeto como mais adiantado do que o código realmente está (Supabase citado como camada de dados, mas nunca integrado).
- `docs/checkpoint.md` é lixo de outro projeto (template "SaudeCicloDaVida" gerado por outra IA, sem relação direta).

**Decisão:** Não reaproveitar o backend/frontend como código. Nenhuma ação necessária.

---

### 2. `C:\Users\joaqu\OneDrive\Projetos\vaultmindos-OLD1`

**Data da análise:** 2026-07-03
**O que é:** Iteração posterior e mais madura do mesmo histórico. Contém três camadas sobrepostas: (1) o mesmo protótipo Flask/Vite do OLD2 (resíduo idêntico); (2) uma pasta `web/` em **Next.js 16 + React 19 + Supabase Auth**, bem mais avançada; (3) uma pilha de documentos de planejamento com ambição maior do que o implementado (`VAULTMIND_BLUEPRINT_MASTER.md`, `schema.prisma`, `PADROES_VISUAIS_V1.md`).

**Achados relevantes (pasta `web/`):**
- Autenticação Supabase real e funcional (login, signup, esqueci-senha, troca de senha via Server Actions) — mesmo padrão usado no VaultMindOS atual.
- **Portal de cursos estilo Netflix** em `(academy)/portal/page.tsx`: banner do curso em destaque, grid "Meus Cursos e Trilhas" com progresso por aula concluída, distinção de matrícula paga vs. `source: 'social_project'` (programa social "Primeiro Emprego" embutido no produto). Consome diretamente as tabelas `courses`, `modules`, `lessons`, `enrollments`, `user_progress` via Supabase — qualidade de UI acima da média de protótipo.
- `PADROES_VISUAIS_V1.md`: design system "Enterprise Emerald" concreto e utilizável (fundo `neutral-950`, verde emerald como cor primária, hierarquia de marca ConnectionCyberOS tricolor + logo próprio do produto) — provável material de origem do PPTX `VaultMindOS_Academy_Arquitetura_Navegavel.pptx` (não avaliado visualmente por limitação técnica de renderização remota nesta sessão).

**Achados de alerta:**
- `schema.prisma` modela três produtos não relacionados sob o mesmo `Profile`/`UserRole` (Academy/educação, módulo de saúde com `DoctorProfile`/`Patient`/`clinicalNotes` — dado sensível LGPD, e módulo de marketing/afiliados com `MarketingCampaign`/`Product`) — nenhum dos três está de fato terminado. Prisma nem está instalado no `package.json` (`schema.prisma` é só documento de intenção; o código real usa Supabase direto).
- `dashboard/page.tsx` ("Terminal de Produtos") é uma lista hardcoded de dezenas de SaaS/PLR de terceiros com links `"#"` — decorativo, não funcional, mas reflete um ativo de negócio real (carteira de 200+ SaaS, confirmada no Master Blueprint do ConnectionCyberOS).
- `VAULTMIND_BLUEPRINT_MASTER.md` declara stack "NestJS + Next.js + React Native + Python Automation" — nenhum NestJS ou React Native existe no código; mesmo padrão de documentação otimista do OLD2.
- Cláusula de governança "Extremo Zero" proíbe correção pontual de código (exige reescrever o arquivo inteiro a cada erro) — prática de risco, não recomendada.

**Decisão:** Reaproveitar como ponto de partida para um futuro **módulo Academy/treinamento no VaultMindOS atual**:
- Schema de dados: `courses`, `modules`, `lessons`, `enrollments`, `user_progress` (adaptar para isolamento multi-tenant, seguindo o padrão `ministry_id`/`tenant_id` já exigido nos outros projetos).
- Padrão de página: `portal/page.tsx` (billboard do curso em destaque + grid de cursos com progresso).
- Design system "Enterprise Emerald" como possível linha visual alternativa para o módulo Academy, se destacado do restante do VaultMindOS (hoje em tema claro/neutro).

Descartar: schema de saúde, schema de marketing/afiliados, dashboard "Terminal de Produtos", blueprint com stack NestJS/React Native, cláusula "Extremo Zero".

**Pendência:** revisar o PPTX `VaultMindOS_Academy_Arquitetura_Navegavel.pptx` quando houver ambiente capaz de renderizá-lo (ou via prints enviados manualmente) — pode conter a arquitetura de navegação do módulo Academy com mais detalhe do que os arquivos de código.

---

### 3. `C:\Users\joaqu\Downloads\connectioncyberos-documentation-pack-v1`

**Data da análise:** 2026-07-03
**O que é:** Pacote de instalação de documentação para `C:\Projetos\connectioncyberos\docs`, com script PowerShell (`install-documentation-pack.ps1`, usa `Copy-Item -Force`) e 4 documentos: Master Blueprint, ADR-0001, Repository & Backup Foundation, GitHub Governance — mais um quinto, Documentation Standard, sem equivalente no projeto vivo.

**Achado principal:** os 4 documentos que se repetem são versões **anteriores e mais rasas** dos mesmos documentos já aplicados em `C:\Projetos\connectioncyberos\docs` (construídos na Missão 0/1 do ConnectionCyberOS) — provavelmente o rascunho de origem que depois evoluiu. Rodar o instalador sobrescreveria a documentação atual por uma versão pior.

**Decisão:** Não rodar o instalador. Copiado apenas `documentation-standard-v1.md` para `docs/standards/` (arquivo novo, sem conflito, formaliza regra já seguida na prática). Concluído em 2026-07-03.

---

### 4. `C:\Projetos\DESIGN SYSTEM OFICIAL`

**Data da análise:** 2026-07-03
**O que é:** Não é um projeto legado — é uma proposta/especificação de design system atual, ainda não implementada em nenhum projeto. Dois arquivos `.txt`: um transcript de conversa apresentando o sistema, e um `design-system.json` com os tokens estruturados (cores, tipografia, spacing, radius, shadows) e mapeamento de componentes (buttons, cards, inputs, layouts) usando referência de token (`{colors.primary}`). Nomeado **"CyberOS UI Framework"**, proposto para todo o ecossistema: `audit-cyber-os`, `igrejas-web-os`, `academy-os` e futuros braços.

**Achados:**
- Estrutura do JSON é tecnicamente sólida — formato de design tokens genuíno (tokens → foundations → components → patterns → templates), referenciável por uma pipeline de geração de Tailwind config ou CSS variables. Não é código gerado ainda, só a especificação.
- Paleta: tema **claro**, azul `#0057FF` como primária, teal `#00C2A8` como secundária, fonte Inter.
- Spacing tokens definem só 5 passos (xs/sm/md/lg/xl = 4/8/16/24/32) — mais raso que a escala de 10 passos (4/8/12/16/24/32/48/64/96/128) já em uso no VaultMindOS.
- Menciona `academy-os` como nome de produto — primeira aparição desse nome nesta auditoria; não está claro se é o mesmo módulo Academy discutido para o VaultMindOS (entrada 2) ou um repositório à parte.
- Menciona `audit-cyber-os` — produto ainda não visto em nenhuma pasta avaliada até agora.

**Conflito identificado:** este sistema (claro, azul/teal, Inter) contradiz diretamente o "Enterprise Emerald" encontrado no `vaultmindos-OLD1` (escuro, `neutral-950`, verde emerald) — ambos se apresentam como o padrão visual "oficial" do ecossistema, e ambos citam a Academy como consumidora. Os dois não podem ser "oficiais" ao mesmo tempo sem gerar inconsistência entre produtos.

**Decisão (2026-07-03):** Um design system por produto, não um único padrão para todo o ecossistema. Mapeamento proposto (sujeito a ajuste do fundador):

| Produto | Design system | Motivo |
|---|---|---|
| Módulo Academy (VaultMindOS) | Enterprise Emerald (escuro/verde) | Já tem tela real construída no `vaultmindos-OLD1` (`portal/page.tsx`) usando essa linha |
| `audit-cyber-os`, `igrejas-web-os` e demais dashboards internos/operacionais | CyberOS UI Framework (claro/azul, `design-system.json`) | Nomeado explicitamente para esses produtos na proposta original |
| VaultMindOS (portal de conteúdo, fora da Academy) | Mantém o tema claro/neutro atual, já implementado | Já em produção; não há motivo para reconverter retroativamente sem necessidade |

Nenhum dos dois sistemas foi implementado em código ainda em nenhum projeto ativo — a implementação real (Tailwind config, tokens, componentes) fica para quando cada módulo for de fato construído.

---

## Tabela-resumo de decisões de reaproveitamento

| Origem | Item | Decisão | Status |
|---|---|---|---|
| vaultmindos-OLD1 | Schema `courses/modules/lessons/enrollments/user_progress` | Reaproveitar (adaptar multi-tenant) | Pendente de implementação — aguardando autorização |
| vaultmindos-OLD1 | Padrão de página `portal/page.tsx` (billboard + grid de progresso) | Reaproveitar como referência de UI | Pendente de implementação |
| vaultmindos-OLD1 | Design system "Enterprise Emerald" (`PADROES_VISUAIS_V1.md`) | Avaliar como linha visual do módulo Academy | Pendente de decisão |
| vaultmindos-OLD1 | PPTX `VaultMindOS_Academy_Arquitetura_Navegavel.pptx` | Revisar conteúdo | Pendente — bloqueado por limitação técnica de renderização |
| vaultmindos-OLD2 | Backend Flask/CyberTreinaIA | Descartar | Concluído |
| vaultmindos-OLD1 | Schema saúde, marketing/afiliados, dashboard "Terminal de Produtos" | Descartar | Concluído |
| connectioncyberos-documentation-pack-v1 | `documentation-standard-v1.md` | Reaproveitar | ✅ Aplicado (`docs/standards/documentation-standard-v1.md`) |
| connectioncyberos-documentation-pack-v1 | Demais 4 documentos + instalador | Descartar (superados) | Concluído |
| DESIGN SYSTEM OFICIAL | "CyberOS UI Framework" (`design-system.json`) | Um sistema por produto — ver mapeamento na entrada 4 | Registrado, implementação pendente |

---

## Regra de manutenção deste documento

Toda nova pasta legada avaliada a pedido do fundador deve ganhar uma entrada nova neste arquivo (achados + decisão), e a tabela-resumo deve ser atualizada. Nenhuma decisão de reaproveitamento é implementada sem autorização explícita — este documento registra a análise e a intenção, não substitui a aprovação para codar.
