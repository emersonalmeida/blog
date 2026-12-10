# Pesquisa local que originou a série “Anatomia das Fontes”

**Data:** 10/12/2026  
**Repositório:** `emersonalmeida/blog`  
**Objetivo:** registrar de onde veio cada post da série, o que já estava pesquisado, o que é lacuna e como estender o trabalho sem duplicar esforço.

## Por que esta série

O monorepo do lab já tinha uma base extensa sobre coleta multifonte: o arquivo `analises-possibilidades-estrategias-fontes-datareview-unidata.md` (≈42 mil linhas), o catálogo mestre do Unidata (51 famílias), os mapeamentos de `tipos-de-dados-por-fonte.md` e `potencial-maximo-por-fonte.md`, além de specs por fonte. Faltava transformar esse material interno em texto público, com tese e limites explícitos.

A série não é um tutorial de API. É uma leitura crítica de **o que cada fonte permite afirmar** — e do que ela esconde.

## Inventário

| Família | Documentos locais principais | Card | Post |
|---|---|---|---|
| Índice / método | `analises...`, `catalogo-mestre.md` | EME-265 | `/anatomia-das-fontes/` |
| Suggest | `fonte-suggest-autocomplete.md`, `google-suggest.md`, `descoberta-suggest.md` | EME-266 | `/suggest/` |
| Trends | `analises...` §3.2, `serpapi-fallback-trends-2026-11-05.md`, `Unidata - Fontes.md` | EME-267 | `/trends/` |
| SERP | `fonte-serp-buscadores.md`, `serp-multi-engine-2026-08-25.md`, `eficiencia-coleta-serpapi-2026.md` | EME-268 | `/serp/` |
| YouTube | `youtube.md`, `analises...` §3.4 | EME-269 | `/youtube/` |
| App Stores | `fontes-lojas-apps-games.md`, `google-play-*`, `apple-app-store-*`, `steam-*`, `itchio-*`, `auditoria-campos-loja.md` | EME-270 | `/app-stores/` |
| GitHub | `github.md`, `github-2026-08-25.md`, `eme-111-b004-github-unidata-proxy.md` | EME-271 | `/github/` |
| Reddit + HN | `reddit.md`, `hackernews.md`, `multifonte-duplicatas-e-consenso-2026-10-04.md` | EME-272 | `/comunidades/` |
| Notícias | `gnews.md`, `gdelt.md`, docs de Google News | EME-273 | `/noticias/` |
| Acadêmico | `arxiv.md`, `openalex-*`, `crossref-*`, `doaj-*`, `scholar.md` | EME-274 | `/academico/` |
| Conhecimento | `wikipedia.md`, `openlibrary-*`, `internet-archive-*`, docs de Wikidata | EME-275 | `/conhecimento/` |

## O que já estava pronto

- Configuração, parâmetros, ações e schema por fonte.
- Volumes observados de coleta, erros de rate limit e algumas falhas de benchmark.
- Lacunas explícitas de implementação (blocos dedicados, rotas, paridade entre DataReview e Unidata).
- Catálogo de 51 famílias com prioridade, chaves e saúde.

## O que é lacuna (e precisa de pesquisa nova)

- Limites, preços e SLAs atuais dos provedores (mudam com frequência).
- Cobertura real por país, idioma e categoria — o catálogo diz que existe, não quanto cobre.
- Testes reproduzíveis de qualidade (precisão, recall, duplicatas) por fonte.
- Comparação entre implementações (DataReview vs Unidata) para a mesma fonte.
- Política de retenção, licenças e uso de dados pessoais por fonte.

## Decisão de escopo

A série cobre **famílias prioritárias**, não as 51 fontes individualmente. Cada família pode render subposts por provedor (ex.: Google Play, App Store, Steam e itch.io dentro de “App Stores”). O critério é a pergunta de pesquisa, não a lista de endpoints.

## Como estender

1. Abra um card no projeto **blog** do Linear com a família e a pergunta.
2. Reúna os docs locais e a documentação oficial.
3. Aplique o contrato de seis perguntas: pergunta, cobertura, viés, custo, limite e validação.
4. Escreva o post com tese, método, fontes, limites e checklist.
5. Rode `./scripts/check.sh` e commite por caminho explícito.

## Referências de processo

- `md/processo-e-me/processo-pontapontas-design-historico.md` (monorepo do lab).
- `md/processo-e-me/relatorio-completo-estado-atual.md`.
- `README.md` e `AGENTS.md` deste repositório.
