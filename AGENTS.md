# AGENTS.md — blog

Contrato curto para agentes que trabalham neste repositório.

## Contexto

- Repositório: `emersonalmeida/blog` (Jekyll + Minima + GitHub Pages).
- Site: <https://emersonalmeida.github.io/blog/>.
- Branch de publicação: `main`.
- Idioma dos textos e commits: pt-BR.

## Regras

1. **Não faça `git push` nem `gh pr` sem confirmação explícita do Emerson na sessão.** Entregue commits locais revisáveis.
2. **Não leia `.env`, `~/.ssh`, chaves, tokens ou credenciais.** Não inclua segredos em posts, docs ou exemplos.
3. **Não use `git add .` / `git add -A` / `git commit -a`.** Adicione por caminho explícito, um passo por commit.
4. **Não altere `_site/`** (gerado) nem commite build. `_site/`, `.jekyll-cache/`, `.sass-cache/` e `.directory` são ignorados.
5. **Não duplique o `<h1>`**: o título do post vem do front matter; o corpo começa no texto, não em `# Título`.
6. **Todo post precisa de tese, escopo, fontes e limite declarado.** Sem isso, é rascunho, não publicação.
7. **Front matter mínimo**: `layout`, `title`, `date`, `categories`, `tags`, `description`, `permalink`, `author`.
8. **Datas**: ISO 8601 no front matter; pt-BR no corpo.
9. **Links internos**: use `relative_url` para o próprio site.
10. **Valide antes de commitar**: `./scripts/check.sh` (Docker) ou `bundle exec jekyll build`.

## Comandos úteis

```bash
./scripts/serve.sh          # preview local com Docker
./scripts/check.sh          # build + checagens básicas
bundle exec jekyll build    # build local com Bundler
git status -sb              # estado antes de commitar
```

## Onde está o processo editorial

- `README.md` — setup, publicação, validação e fluxo editorial.
- Monorepo do lab: `md/processo-e-me/processo-pontapontas-design-historico.md`.
- Pesquisas locais: `/home/ea/github/obsidian/pesquisa/` e `/home/ea/github/obsidian/projetos/unidata/`.

## Posts a partir de conversas com IA

Quando Emerson pedir para registrar uma conversa, pesquisa ou atividade com IA,
ou encomendar pesquisa e artigo, siga `docs/conversas-para-posts.md`. O fluxo vale
para qualquer ferramenta, incluindo ChatGPT, Codex, Grok, Claude e Gemini.
Conversa é material de pesquisa, não fonte factual independente. Registre o que foi
feito e verificado, separe resultados observados de propostas e cite fontes
primárias para afirmações externas. Pode criar ou atualizar posts e fazer commit
local após revisão e validação; `push` continua manual.
