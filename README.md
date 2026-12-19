# ea/blog

Blog pessoal de **Emerson Almeida** sobre design, tecnologia, dados e IA.

- **Site**: <https://emersonalmeida.github.io/blog/>
- **Stack**: Jekyll 3.10 + tema Minima, publicado no GitHub Pages
- **Idioma**: pt-BR
- **Repositório**: <https://github.com/emersonalmeida/blog>

## Estrutura

| Caminho | O que é |
|---|---|
| `_config.yml` | Configuração do Jekyll (URL, `baseurl`, tema, plugins, paginação) |
| `_posts/` | Posts, um arquivo por texto, nome `AAAA-MM-DD-slug.md` |
| `_layouts/default.html` | Layout base (head, SEO, feed, header/footer do Minima) |
| `_includes/google-analytics.html` | GA4, carregado apenas em produção |
| `assets/main.scss` | Customizações sobre o Minima; compila para `/assets/main.css` |
| `assets/img/` | Favicons e imagens do site |
| `index.html` | Home paginada (`layout: home`, até 20 posts por página) |
| `sobre.md`, `contato.md` | Páginas fixas |
| `categorias.md`, `tags.md` | Índices gerados a partir do front matter dos posts |
| `404.md` | Página de erro do GitHub Pages |
| `scripts/` | Atalhos de build, validação e commit local de um post |
| `docs/` | Notas internas de pesquisa e processo (não publicadas) |

## Rodar localmente

### Opção A — Bundler (recomendado)

Requisitos: Ruby 3.x e Bundler.

```bash
bundle install
bundle exec jekyll serve --livereload
```

Abra <http://127.0.0.1:4000/blog/>. O `baseurl: /blog` é aplicado também no preview local.

### Opção B — Docker (sem instalar Ruby)

```bash
./scripts/serve.sh
```

O script usa a imagem local `ea/blog-dev` (construída com `Dockerfile.dev`) e monta o diretório atual em `/srv/jekyll`. Requer Docker.

### Build de produção

```bash
JEKYLL_ENV=production bundle exec jekyll build
```

O resultado fica em `_site/` (não versionado). Em produção, o GitHub Pages roda o build com `JEKYLL_ENV=production`, então o GA4 é incluído.

## Publicar

1. Rode a validação local (abaixo).
2. Revise o diff: `git status -sb` e `git diff`.
3. Faça commits pequenos, por caminho explícito.
4. **O push é feito pelo proprietário do repositório.** O GitHub Pages publica a partir da branch `main`.
5. Confira o site e o `feed.xml` depois do build do Pages.

Para um post isolado, `./scripts/commit-post.sh _posts/AAAA-MM-DD-slug.md` valida o build e cria um commit local só com esse arquivo. O push continua manual.

> Política do lab: agentes não fazem `git push` nem `gh pr` sem confirmação explícita do Emerson na sessão.

## Validar

```bash
./scripts/check.sh
```

O script roda o build em Docker, exige as páginas de categorias/tags e verifica links e imagens locais com `scripts/check-links.rb` (Nokogiri da imagem). Não acessa a rede nem valida fragmentos ou destinos fora do `baseurl`. Se você usa Bundler, rode `bundle exec jekyll build` e inspecione `_site/`.

Checklist manual mínimo:

- [ ] `bundle exec jekyll build` sem erro (ou `./scripts/check.sh`).
- [ ] Home lista os posts, com título, data e resumo.
- [ ] `/blog/categorias/` e `/blog/tags/` listam os termos (sem Liquid cru na página).
- [ ] Posts têm **um único `<h1>`** (o título vem do front matter; não repita `# Título` no corpo).
- [ ] `feed.xml`, `sitemap.xml` e `robots.txt` respondem 200.
- [ ] Favicon resolve (`/assets/img/favicon.svg` e `.ico`).
- [ ] Nenhum segredo, token, `.env` ou dado pessoal no diff.

## Fluxo editorial

O blog usa o processo ponta a ponta documentado no monorepo do lab. Em resumo:

1. **Tese** — qual argumento o post defende? Sem tese, não começa.
2. **Escopo** — menos é mais: um recorte, não uma enciclopédia.
3. **Coleta** — fontes primárias e secundárias, com data de consulta.
4. **Validação** — cruzar dados, separar fato de hipótese e declarar lacunas.
5. **Narrativa** — aprovar o fio condutor antes de produzir o texto final.
6. **Produção** — escrever com voz própria, exemplos e conexão com o trabalho atual.
7. **Referências** — toda afirmação factual relevante tem fonte.
8. **Publicação** — revisão humana, commit, build e verificação no site.

### Posts a partir de conversas com IA

O procedimento para transformar uma conversa ou atividade com IA em post está em [`docs/conversas-para-posts.md`](docs/conversas-para-posts.md). A conversa entra como material de pesquisa. O texto público precisa de tese, escopo, fontes e limite declarado. Agentes seguem o mesmo arquivo, indicado no `AGENTS.md`.

O primeiro uso, em 16/12/2026, gerou o post `/ia-acelera-produto-inteiro/`. O rascunho anterior, um método de 30 dias sem a comparação dos experimentos, está em [`docs/rascunho-ciclo-30-dias-com-ia.md`](../obsidian/temas/ia-agentes/ia-agentes-referencia-rascunho-interno-ciclo-de-30-dias-com-ia.md).

No mesmo dia, o [experimento sobre a origem do design](../obsidian/projetos/blog/blog-pesquisa-experimento-pesquisa-com-ia-que-vira-post.md) testou a entrada alternativa: encomendar pesquisa e artigo a um subagente, com revisão pelo agente principal. O resultado está em `/origem-do-design-evidencias/`, acompanhado de um [dossiê de fontes e afirmações](../obsidian/projetos/blog/blog-pesquisa-documental-a-origem-do-design.md). O teste verifica esse fluxo e não estabelece superioridade universal sobre reaproveitar chats.

O [registro da sessão de 16/12/2026](../obsidian/registros/2026/blog-registro-2026-12-16-da-sessao-pesquisa-com-ia-e-conteudo-do-blog.md) reúne o inventário editorial, o diagnóstico operacional, as entregas, as validações e as pendências para continuidade.

### Convenções de post

- Nome do arquivo: `AAAA-MM-DD-slug.md`.
- Front matter mínimo: `layout: post`, `title`, `date`, `categories`, `tags`, `description`, `permalink`.
- `author` deve refletir a autoria real (ex.: `"Orca (pesquisa), Emerson (revisão)"`).
- **Não** repita o título como `# H1` no corpo: o layout já renderiza o título.
- Use `##` e `###` para a hierarquia interna.
- Links internos com `relative_url` quando forem para o próprio site.
- Tabelas e blocos de código são bem-vindos; mantenha o texto legível no mobile.
- Datas em pt-BR no texto; no front matter, ISO 8601 com fuso de Brasília (`-0300`).

### Série “Anatomia das Fontes”

Série sobre o que cada fonte de dados permite afirmar — e o que ela esconde. Índice em `/anatomia-das-fontes/`.

| Post | Pergunta |
|---|---|
| `/suggest/` | O que se digita antes da busca? |
| `/trends/` | O interesse relativo subiu, caiu ou mudou de escala? |
| `/serp/` | O que um motor decidiu mostrar? |
| `/youtube/` | O que a atenção em vídeo revela? |
| `/app-stores/` | O que a voz do usuário em quatro lojas permite comparar? |
| `/github/` | O que “adoção” significa quando stars não são uso? |
| `/comunidades/` | O que uma comunidade fala — e o que nunca fala? |
| `/noticias/` | Onde termina o evento e começa o enquadramento? |
| `/academico/` | O que o metadado cobre e o texto completo esconde? |
| `/conhecimento/` | Quando a enciclopédia é contexto e quando vira muleta? |

Os bastidores da pesquisa estão em [`docs/pesquisa-local-fontes.md`](../obsidian/temas/pesquisa-fontes/pesquisa-fontes-pesquisa-local-que-originou-a-serie-anatomia-das-fontes.md).

## Limitações conhecidas

- O build oficial é o do GitHub Pages; a versão local pode variar se o `Gemfile.lock` não estiver commitado.
- Não há CI próprio: a validação é local e manual.
- O tema Minima fornece `header.html` e `footer.html`; este repositório só sobrescreve o `default.html`.
- A paginação (`jekyll-paginate`) aparece quando houver mais de 20 posts.
- O GA4 não roda em preview local (`JEKYLL_ENV` diferente de `production`).

## Segurança

- Nunca commite `.env`, chaves, tokens ou dados pessoais.
- O ID do GA4 é público por natureza, mas não é uma credencial.
- O arquivo `.directory` (metadado do gerenciador de arquivos) é ignorado pelo git.

## Licença

Conteúdo © Emerson Almeida. Código do site disponível no repositório; não há licença explícita até o momento.
