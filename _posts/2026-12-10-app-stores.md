---
layout: post
title: "App Stores: a voz do usuário em quatro lojas"
date: 2026-12-10 14:00:00 -0300
categories: [series, dados, pesquisa]
tags: [app-stores, google-play, app-store, steam, itchio, reviews, unidata]
author: "Orca (pesquisa), Emerson (revisão)"
description: "Google Play, App Store, Steam e itch.io parecem a mesma fonte com nomes diferentes, mas cada loja responde a uma pergunta distinta — e todas são fáceis de enviesar."
permalink: /app-stores/
---

Você abre a ficha de um app, vê a nota agregada, quarenta mil avaliações e três comentários recentes reclamando da última atualização. A nota diz uma coisa, o texto diz outra, e a data explica a diferença. Nenhum está errado: são camadas do mesmo produto, e a maioria das pesquisas escolhe uma e chama de verdade.

A tese deste post: **reviews de loja são a maior base pública de voz do usuário que existe — e a mais fácil de enviesar**. Quatro lojas costumam ser tratadas como uma só: Google Play, App Store, Steam e itch.io. Não são. Cada uma tem público, unidade de análise, ordenação e vocabulário próprios. Somá-las sem separar produz um número grande com significado pequeno.

## O que cada loja responde — e o que não responde

| Loja | Responde bem | Não responde |
|---|---|---|
| **Google Play** | Recepção de apps Android, notas, instalações, resposta do desenvolvedor, quebra por versão | iOS, receita, quem não avalia, quem desinstalou antes de escrever |
| **App Store** | Recepção de apps iOS por país (storefront), comparação com a Play pelo título | Android, base total, utilidade da review (`thumbsUp` inconsistente) |
| **Steam** | Recepção de jogos de PC, recomendação binária, tempo jogado, idioma, compra verificada | Mobile, nota em estrelas, quem não tem o jogo na conta |
| **itch.io** | Catálogo indie, preço, gênero, comentários de comunidade | Nota estruturada, reviews de comprador, volume estatístico |

A diferença mais importante está na **unidade de medida**. Play e App Store dão estrelas de 1 a 5. Steam dá um booleano: recomenda ou não. itch.io, no scrape do Unidata, não dá nota — o que existe são comentários na página do jogo. Colocar as quatro numa média única não é normalizar: é inventar.

Há também uma diferença de **quem fala**. Na Play e na App Store, qualquer pessoa que instalou pode avaliar, inclusive quem nunca abriu o app direito. Na Steam, a review vem de uma conta que possui o jogo, e o RAW traz `steam_purchase` e `early_access` — dá para separar compra, cópia e acesso antecipado. No itch.io, o que se coleta é post de comunidade. São três regimes de prova distintos.

## Como o Unidata e o DataReview coletam

### Google Play

A fonte usa `google-play-scraper` com fallback HTML. As ações são `search` (termo, país, idioma, quantidade), `app` (metadados de um appId), `reviews` (appId, ordenação, 1 a 10.000 reviews) e `list` (top charts por coleção e categoria).

A ordenação de reviews aceita `recent`, `helpful`, `rating` e `mixed`. O `mixed` não é um quarto critério: mescla os três primeiros e deduplica. Isso decide a amostra — uma reclamação antiga com muitos votos não aparece na coleta por data, e um bug de ontem pode não ter voto para a coleta por utilidade.

### Apple App Store

A coleta em três fases: um *sweep* por SSR em cerca de 50 storefronts com concorrência 8; um aprofundamento via amp-api em 6 a 14 países, com atraso de 200 ms e backoff em 429 (cerca de 1 requisição por segundo); e fallback por RSS nos storefronts primário, `us` e `gb`. Metadados vêm do iTunes Search/Lookup.

A App Store é uma federação de storefronts: a mesma review não existe em todos, e a nota depende de qual loja respondeu. "A App Store" sem dizer de onde é um recorte arbitrário.

### Steam

A busca tenta primeiro o JSON de `storesearch` e cai para o HTML de `search` quando não há jogos. As reviews vêm de `appreviews`, com filtro de idioma (`steamLangs`), filtro temporal (`recent`, `updated`, `all`) e até 100 por requisição. Os detalhes usam `appdetails`.

Aqui há uma falha documentada: `appdetails` devolve 19 campos, mas o RAW salvo pela rota de detalhes contém apenas o título. A análise usa os campos na coleta; a auditoria posterior, não. Só aparece quando alguém tenta reproduzir um resultado seis meses depois.

### itch.io

A coleta é scrape HTML dedicado (`uni-itchio`): busca em `.game_cell` e, opcionalmente, comentários em `.community_post` a partir da URL do jogo. O DataReview tem um fallback autenticado com `ITCH_IO_API_KEY` não declarado no catálogo do Unidata, e a fase de comentários é frágil.

### O hub

O hub `stores` junta as quatro lojas em até 16 combos de loja × país, com busca, detalhes, reviews e *peers* cross-store. A comparação Play × App Store é feita **pelo título**, não por entidade unificada (`labEntityKey`). "O mesmo app nas duas lojas" é hipótese de pareamento.

## O que vem no resultado

O Unidata normaliza tudo em `UniItem`, com quatro tipos: `app`, `game`, `review` e `community_post`.

No nível do app ou jogo vêm metadados de loja: `id`, `name`, `developer`, `rating`, `ratingCount`, `histogram`, `installs`, `version`, `genre` (Play); `appId`, preço, gêneros, plataformas e Metacritic (Steam); título, URL, autor, preço e nota (itch.io no DataReview).

No nível da review, o formato comum carrega `rating` (1–5 ou o booleano `recommended`), texto, autor, data, país, versão, votos úteis e resposta do desenvolvedor. Cada loja preenche um subconjunto:

| Campo | Play | Apple | Steam | itch.io |
|---|---|---|---|---|
| Nota 1–5 | sim | sim | não (booleano) | não no scrape |
| Versão | sim | parcial | não (appId) | não |
| País | sim | sim (storefront) | busca, não review | não |
| Votos úteis | `thumbsUp` | inconsistente | `votesUp` | não |
| Tempo jogado | não | não | `playtimeHours` | não |
| Resposta do dev | sim | não documentado | não | não |

O resultado também traz métricas de qualidade do próprio dado: `datePct`, `versionPct`, `countryPct` e `replyPct` — a fração de reviews que preenche cada campo. Média sobre 40% das reviews com data é média de outra coisa.

## Por que comparar lojas é difícil

1. **Públicos diferentes.** Android, iOS, PC e indie não são o mesmo mercado nem a mesma demografia. Uma queixa de performance no Android pode não existir no iOS.
2. **Categorias incompatíveis.** App de produtividade, jogo mobile, jogo AAA e jam de 48 horas não compartilham escala de expectativa.
3. **Ordenação.** Play mistura três sorts; Steam pondera utilidade (`weighted_vote_score`); a App Store responde por storefront. "Mais recentes" e "o que o algoritmo destacou" são amostras diferentes.
4. **Moderação.** Toda loja remove conteúdo, e o removido não aparece nem como ausência declarada.
5. **Incentivo.** Reviews patrocinadas e campanhas coordenadas existem. **Hipótese, não medição**: nenhuma fonte documentada aqui expõe um campo que detecte isso. Restam padrões — pico de nota em janela curta, texto repetido, conta nova — tratados como suspeita, não prova.

## Análises possíveis

O determinístico, com as fórmulas documentadas:

- **Buckets de sentimento**: proporção de notas ≥ 4, = 3 e ≤ 2. Na Steam, proporção de `recommended=true`.
- **Regressão por versão**: média da versão contra a média geral; sinaliza delta menor que −0,7 com pelo menos 5 reviews na versão.
- **Taxonomia de temas**: dez categorias com severidade padrão — `crash/stability` (9), `sync/data-loss` (9), `billing/subscription` (8), `login/account` (8), `performance` (7), `onboarding/ux` (6), `support` (6), `ads` (5), `feature-request` (4), `praise` (2).
- **Priority score por tema**: recorrência (0,35) + severidade (0,35) + exposição (0,30).
- **Taxa de resposta do desenvolvedor**, split por país, série mensal, mineração de reviews úteis, histograma e diferença entre nota da loja e média da amostra.
- **Sentimento ponderado por tempo jogado** (Steam), que separa quem jogou duas horas de quem jogou duzentas.

Com IA entram extração de tema, clusterização de problemas, mineração de pedidos de feature e resumo executivo — **hipótese bem instrumentada**, não medição de mercado.

As hipóteses testáveis documentadas são quatro: uma release causou regressão; crash domina os negativos; o desenvolvedor ignora usuários (resposta abaixo de 5%); o mercado brasileiro avalia pior que o americano. Cada uma tem critério de confirmação — e pode falhar.

## Limites, viés e falhas

- **País e idioma.** A review que existe em `br` pode não existir em `us`. Filtrar por idioma na Steam muda a amostra; não filtrar mistura populações.
- **Paginação.** Play vai até 10.000 reviews; Steam devolve até 100 por requisição; a App Store depende de `maxReviews` e do storefront. Em apps grandes, você nunca tem "todas".
- **Apps sem reviews.** Ausência de review não é ausência de problema: é ausência de voz, e quem escreve não é amostra aleatória.
- **Review bombing.** Picos coordenados distorcem nota agregada e série temporal; a fonte não marca o fenômeno.
- **APIs não oficiais.** `google-play-scraper`, `appreviews`, amp-api e o scrape do itch.io não têm SLA. Mudam sem aviso.
- **Versão parcial.** Sem versão não há regressão por release, só uma média que esconde a mudança.
- **Pareamento cross-store.** Comparar pelo título erra em nomes genéricos.

## Checklist para usar App Stores numa pesquisa

- [ ] Defini a pergunta: recepção, regressão, tema ou comparação?
- [ ] Escolhi loja, país e idioma **antes** de coletar, e registrei.
- [ ] Sei qual ordenação foi usada e quantos sorts foram mesclados.
- [ ] Verifiquei `datePct`, `versionPct` e `countryPct` antes de calcular médias.
- [ ] Separei estrelas (Play/Apple) de recomendação (Steam) — não misturei escalas.
- [ ] Tratei o pareamento entre lojas como hipótese de título, não como identidade.
- [ ] Procurei picos e texto repetido antes de afirmar "os usuários acham".
- [ ] Registrei data, versão do coletor e o que é hipótese.

## Método e fontes

Este post usa, com data de referência **10/12/2026**:

- `docker/md/analises-possibilidades-estrategias-fontes-datareview-unidata.md` §12 "Entretenimento, cultura e games" — Steam (item 49), SteamTop (50) e o bloco complementar do itch.io.
- `obsidian/projetos/unidata/fontes-lojas-apps-games.md` — ações, campos por loja, taxonomia de temas, fórmulas, hipóteses, QA.
- `obsidian/projetos/unidata/google-play-2026-08-25.md` e `apple-app-store-2026-08-25.md` — docs canônicas das fontes `google` e `apple`.
- `obsidian/projetos/unidata/steam-2026-08-25.md` e `itchio-2026-08-25.md`.
- `obsidian/projetos/unidata/auditoria-campos-loja.md` — auditoria de cobertura de campos (Tier 0, sem chave).
- `obsidian/projetos/unidata/potencial-maximo-por-fonte.md` — seções `stores`, `google`, `apple`, `steam`, `itchio`.

As specs datam de **25/08/2026**; a análise setorial é de outubro de 2026. Números podem ter mudado. Para o enquadramento da série, ver [Anatomia das fontes]({{ '/anatomia-das-fontes/' | relative_url }}).

## Limitações deste post

Não executei coleta nesta rodada: a descrição vem da documentação local e dos coletores citados, não de teste ao vivo. Não cobri reviews pagas em profundidade — o tema aparece como hipótese porque as fontes não oferecem detecção direta. Também não avaliei a paridade fina entre DataReview e Unidata em cada loja nem aspectos legais e de termos de uso.

## Conclusão

As quatro lojas se parecem apenas no nome "app store". A Play mede recepção mobile com estrelas e instalações; a App Store mede o mesmo em outro storefront; a Steam mede recomendação de quem jogou, com tempo jogado como contexto raro; o itch.io mede comunidade indie, sem nota confiável. "O que os usuários acham?" só tem resposta depois de dizer **quais usuários**, **em qual loja** e **com qual régua**.

O valor está em cruzar o que a pessoa disse, quando disse e o que mudou no produto entre uma coisa e outra. Quem faz esse cruzamento tem evidência. Quem soma estrelas de lojas diferentes tem um número — e a obrigação de explicar por que ele não significa nada.
