# ConnectionCyberOS — Documentation Standard v1.0

## Regra Principal

Nenhuma decisão técnica importante deve ficar apenas em conversa.

Toda decisão deve ser salva em:

```text
docs/
```

## Estrutura Oficial

```text
docs/
├── blueprint/
├── devops/
├── github/
├── backup/
├── security/
├── database/
├── infrastructure/
├── projects/
├── standards/
└── architecture-decisions/
```

## Nome dos Arquivos

Usar kebab-case, por exemplo:

```text
github-governance-v1.md
repository-backup-foundation-v1.md
documentation-standard-v1.md
```

## Commit de Documentação

```text
docs: add <nome-do-documento>
```

## Decisão Técnica

Documentação passa a ser ativo oficial do projeto, versionada junto com o código.
