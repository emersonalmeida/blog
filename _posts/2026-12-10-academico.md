---
layout: post
title: "Acadêmico: arXiv, OpenAlex, Crossref, DOAJ e Scholar"
date: 2026-12-10 09:30:00 -0300
categories: [series, dados, pesquisa]
tags: [academico, arxiv, openalex, crossref, doaj, coleta-de-dados, unidata]
author: "Orca (pesquisa), Emerson (revisão)"
description: "A fonte mais auditável e a mais lenta da série: o que arXiv, OpenAlex, Crossref, DOAJ e Semantic Scholar provam, o que só sugerem e onde o preprint passa por consenso."
permalink: /academico/
---

Em 7 de novembro de 2026, o proxy `unidata-collect` devolveu **dois itens** para a fonte `arxiv`. HTTP 200, `kind: paper`, um `unidataRunId` de exemplo (`c62906723254`). Dois. O teste provava que o encanamento funcionava — não que a cobertura existia. Essa distinção é o post inteiro.

A tese: **a pesquisa acadêmica é a fonte mais auditável e a mais lenta da série**. Auditável porque quase tudo tem identificador persistente, versão e licença. Lenta porque o ciclo de publicação é longo e a evidência real mora no texto completo, não no registro. O problema central não é achar paper: é saber o que o metadado cobre, o que o texto completo esconde e onde o preprint vira consenso sem revisão.

## O que cada base responde — e o que não responde

| Fonte | Responde bem | Não responde |
|---|---|---|
| **arXiv** | O que está sendo submetido agora, em quais categorias, por quais grupos | Se o paper foi revisado ou aceito |
| **OpenAlex** | Quem publicou, onde, com quem, com quantas citações | Se a citação é elogio, crítica ou ruído |
| **Crossref** | DOI, publisher, referências declaradas | Se o artigo é bom ou foi lido |
| **DOAJ** | O que é acesso aberto, sob qual licença, com qual APC | O que está fechado — e a maior parte está |
| **Semantic Scholar** | Tração de citação, autores, ano, abstract | Cobertura uniforme entre áreas e idiomas |

Quatro das cinco respondem "o que existe e como se conecta". Nenhuma responde "o que é verdade". Fonte acadêmica é infraestrutura bibliográfica, não validação científica.

## Como o Unidata e o DataReview coletam

arXiv e Semantic Scholar operam em L3, API pública direta, sem chave.

**arXiv.** `GET https://export.arxiv.org/api/query`, retorno Atom. Parâmetros: `query` (vira `search_query=all:{q}`), `sort` (`relevance`, `submittedDate`, `lastUpdatedDate`), `limit` (1–100), `cat` (`cat:cs.AI`), `dateFrom`/`dateTo` como `submittedDate:[A TO B]`. A spec diz default 20; o catálogo diz 25 — duas leituras do mesmo código, e detalhe suficiente para mudar um resultado sem ninguém notar. Rate limit de ~3s entre chamadas ("polite use"): não é teto de volume, é etiqueta de conduta. No DataReview a rota é `uniArxiv.ts`; no Unidata, `arxiv.py`. Em novembro, arXiv foi a quarta fonte migrada para o proxy, com o ramo legado `fetchArxivPapers` removido (EME-113).

**OpenAlex.** Potencial declarado alto: works na casa das centenas de milhões, autores, instituições, citações, topics, filtro de acesso aberto e URLs de PDF, API gratuita. A realidade: a migração (EME-116) está registrada como **bloqueado-upstream** — `RuntimeError: No sources available`, `POST :8090/collect` derruba a conexão e o proxy devolve **502**. O código de prova de conceito foi revertido da `main`. No laboratório, hoje, OpenAlex não sobe; o pipeline usa `fetchConnector` legado.

**Crossref.** Metadado de DOI: título, autores, periódico, referências, licença, financiamento, clinical trials. Rate limit declarado de 50 req/s no *polite pool*. É a espinha dorsal da citação formal. O catálogo lista a fonte como habilitada, mas a documentação de potencial registra que o coletor `crossref.py` **não existe**: está no mapa, não no encanamento.

**DOAJ.** Artigo, volume, issue, licença, abstract, subjects, URL de texto completo, APC, publisher. Mesmo padrão: habilitada no catálogo, `doaj.py` **não existe**.

**Semantic Scholar.** `api.semanticscholar.org/graph/v1/paper/search`, sem chave, `limit` 20 (máx. 100), `fields` padrão `title, abstract, authors, year`. Tier **0**, perfil `no_keys`, backoff em **429**. E `scholar` é **alias canônico** de Semantic Scholar, não provedor independente — o catálogo avisa para não contar duas vezes. Google Scholar (scrape + SerpAPI) é outra coisa e não deve ser somado como sexta base.

## O que vem no resultado

Tudo é normalizado em `UniItem`, com `kind: paper`.

| Campo | arXiv | Semantic Scholar | OpenAlex / Crossref / DOAJ |
|---|---|---|---|
| `title` | ✓ | ✓ | ✓ |
| `text` | summary | abstract | abstract (DOAJ); ausente em Crossref |
| `url` | abstract | paper | registro |
| `score` | — | citações | citações |
| `date` | submissão | ano | publicação |
| `meta.authors` | array | array | array |
| `meta.categories` | `cs.*`, `physics.*`, `math.*` | — | topics (OpenAlex) |
| `meta.arxivId` / `pdfUrl` | ✓ | — | PDF OA (OpenAlex) |

Duas armadilhas. Primeira: **`score` não é a mesma métrica** — em Semantic Scholar, OpenAlex e Crossref aponta para citações; em arXiv não existe. Ordenar lista multifonte por `score` mistura citações acumuladas com posição de relevância e produz ranking sem significado; o próprio documento de análise do laboratório levanta isso. Segunda: **`text` não é o paper**, é o abstract quando existe. Ausência de `text` não é ausência de conteúdo — é o metadado dizendo que não carrega conteúdo.

## Metadado, texto completo e citação

**Metadado** prova existência e identidade. Um DOI em Crossref prova que alguém registrou aquele objeto com aquele título naquele veículo. É certidão de nascimento, não atestado de qualidade.

**Texto completo** prova conteúdo: método, amostra, teste, limitação, conflito de interesse. Sem ele, você não sabe se o abstract corresponde ao corpo — e abstract otimista é um gênero literário. Aqui mora o limite mais duro: arXiv entrega PDF; DOAJ entrega URL quando disponível; OpenAlex entrega PDF só se for OA; Crossref entrega link de publisher, que pode ser paywall. Acesso ao full text não é campo do registro, é negociação separada.

**Citação** prova circulação, não verdade. Cresce com idade, varia por área, é inflada por autocitação e por revisões, e cada base mede em janela diferente. 300 citações em 2 anos e 300 em 15 anos contam histórias opostas. Sem normalizar por campo e ano, é ruído com aparência de rigor.

E o ponto que a série já sinalizou: **arXiv é preprint, não consenso**. Passou por moderação de submissão, não por revisão por pares. Quando a imprensa cita "estudo mostra", pode estar citando um PDF de terça-feira.

## Análises possíveis — e o que é hipótese

Análises determinísticas documentadas para arXiv: `arxiv-category-mix` (frequência de categorias), `arxiv-emergence-rate` (papers/mês por keyword), `arxiv-author-recurrence` (autores com ≥2 papers no run), `arxiv-keyword-in-title` (TF-IDF de títulos) e `arxiv-freshness` (% dos últimos 90 dias). Para Semantic Scholar: `scholar-citation-traction` e `global-term-freq`.

Com isso monta-se **estado da arte** (o que apareceu em 90 dias e em quais categorias), **lacuna** (termo que cresce em arXiv e não em periódicos com DOI), **rede** (coautoria e recorrência) e **impacto** (tração normalizada por idade).

**Fato** é a aritmética sobre o que foi coletado: distribuição de categorias, taxa de emergência, autores recorrentes. **Hipótese** é que arXiv antecipe periódicos, que recorrência indique grupo consolidado, que lacuna indique tema imaturo, que citação reflita importância. Nenhuma dessas proposições está provada por uma coleta. E o "hype validation" — cruzar arXiv com Trends e Hacker News — soma três recortes diferentes (submissão, busca, atenção) e não produz medida de maturidade científica.

## Limites, viés e falhas

- **Rate limit como desenho.** 1.000 papers em arXiv custam dezenas de requisições e alguns minutos só de espera. Não é bug; é o custo da fonte.
- **Cobertura por área e idioma.** arXiv é forte em exatas, computação e física; fraco em humanidades, direito e saúde clínica. DOAJ enviesa para o que é aberto. Pesquisa em português e espanhol aparece menos.
- **Preprint versus peer review.** Filtrar "publicado em periódico" exige cruzar arXiv com Crossref por DOI — cruzamento não implementado hoje.
- **Duplicatas.** O mesmo trabalho pode ser preprint, versão de congresso e PDF em repositório. Sem dedup por DOI + arXiv ID + título normalizado, a contagem infla. Duplicata é erro de método, não de API.
- **Acesso ao full text.** Paywall, PDF escaneado, OCR ruim, link morto. O registro sobrevive ao artigo; o link não.
- **Falhas de encanamento.** OpenAlex bloqueado (EME-116). Crossref e DOAJ com entrada de catálogo e sem coletor. E2E de arXiv com 2 itens: prova de fiação, não de capacidade.
- **Alias contado como fonte.** `scholar` e `semanticscholar` são o mesmo. Somar os dois reporta cobertura maior do que existe.

## Checklist

- [ ] Defini a pergunta: estado da arte, lacuna, rede ou impacto?
- [ ] Escolhi a base pela cobertura da **área**, não pela fama da API.
- [ ] Registrei data, query, categoria, `sort` e `limit`.
- [ ] Sei se leio metadado, abstract ou texto completo — e digo no relatório.
- [ ] Não tratei citação como qualidade; normalizei por idade e campo.
- [ ] Verifiquei preprint versus versão revisada.
- [ ] Deduplicatei por DOI, arXiv ID e título normalizado.
- [ ] Documentei itens sem PDF, sem abstract e sem DOI como lacuna.
- [ ] Registrei falhas de coleta (429, 502, timeout) em vez de omiti-las.
- [ ] Tratei conclusão de "tendência" como hipótese para outra fonte.

## Método e fontes

- `obsidian/projetos/unidata/arxiv.md` — endpoint, parâmetros, rate limit, schema, análises.
- `obsidian/projetos/unidata/openalex-2026-08-25.md`, `crossref-2026-08-25.md`, `doaj-2026-08-25.md` — stubs canônicos.
- `obsidian/projetos/unidata/scholar.md` — Semantic Scholar, tier 0, 429, schema.
- `obsidian/projetos/unidata/2026-11-07-eme-113-b004-arxiv-unidata-proxy.md` — E2E de arXiv (2 itens).
- `obsidian/projetos/unidata/2026-11-07-eme-116-b004-openalex-unidata-proxy.md` — OpenAlex bloqueado, 502.
- `obsidian/projetos/unidata/potencial-maximo-por-fonte.md` — potencial de arXiv, OpenAlex, Crossref, DOAJ e Scholar.
- `docker/md/analises-possibilidades-estrategias-fontes-datareview-unidata.md` §16 e seção 3.6.

Data de referência: **10/12/2026**. Registros operacionais de **7/11/2026**; stubs de **25/8/2026**.

## Limitações e conclusão

Não rodei coleta nova. O que descrevo de Crossref, DOAJ e OpenAlex vem do catálogo e da documentação local — e por isso registro ausência de coletor em vez de descrever comportamento que não observei. Limites e contagens mudam sem aviso. O post não cobre patentes, medRxiv nem repositórios institucionais, e não resolve o problema estatístico de comparar impacto entre áreas — apenas se recusa a fingir que resolve.

A fonte acadêmica é a mais auditável da série porque quase tudo tem identificador, e a mais lenta porque o identificador não é o argumento. Metadado diz que o paper existe; texto completo diz o que ele fez; citação diz que alguém o mencionou. Três provas, três forças, e a confusão entre elas é a falha mais comum. No laboratório: arXiv funciona e foi migrado; Semantic Scholar responde com backoff; OpenAlex está bloqueado; Crossref e DOAJ têm endereço e nenhum coletor. Dois itens num E2E não são cobertura — são a promessa de que dá para começar.

Quem quer resposta rápida usa suggest. Quem quer evidência defensável precisa do paper, do método, da data e da declaração explícita do que não conseguiu ler. A próxima fonte é a que todos citam e poucos auditam: [Conhecimento]({{ '/conhecimento/' | relative_url }}). Para o recorte de imprensa, veja [Notícias]({{ '/noticias/' | relative_url }}).
