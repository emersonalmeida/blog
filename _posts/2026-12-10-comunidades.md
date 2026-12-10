---
layout: post
title: "Reddit + Hacker News: amostras de comunidade"
date: 2026-12-10 09:10:00 -0300
categories: [series, dados, pesquisa]
tags: [reddit, hacker-news, comunidades, coleta-de-dados, unidata]
author: "Orca (pesquisa), Emerson (revisão)"
description: "Reddit e Hacker News mostram linguagem, objeções e silêncios de duas comunidades específicas; upvotes medem concordância, não mercado."
permalink: /comunidades/
---

Se você pedir a um buscador de comunidades "o que as pessoas acham de X", a resposta virá ordenada por votos. Os primeiros lugares serão memoráveis: uma piada seca, uma reclamação bem escrita, um título provocativo. A objeção mais útil — a que explica por que um time abandonou uma ferramenta, com custo e operação — costuma estar num comentário de três parágrafos, com dois upvotes.

A tese: **Reddit e Hacker News são amostras de comunidades, não do mercado**. O valor está na linguagem, nas objeções e no que quase ninguém escreve — não na contagem de upvotes. Voto mede concordância de quem estava ali na primeira hora, não importância, representatividade ou verdade.

## O que cada comunidade responde — e o que não responde

As duas fontes compartilham o mesmo erro de leitura: alguém coleta "o que estão falando" e apresenta como "o que o mercado pensa".

O **Reddit** responde sobre experiência relatada: quais problemas aparecem, com que palavras, em quais subreddits, com que comparações e workarounds. É onde se encontra o vocabulário de quem usa — inclusive o vocabulário errado, que revela modelo mental. Também mostra controvérsia: proporção baixa de votos positivos com muitos comentários indica divisão, não necessariamente rejeição. Não responde quantas pessoas têm o problema, quanto pagariam nem o que pensa quem não participa daquela comunidade. E não responde o principal: por que quem leu não escreveu.

O **Hacker News** responde sobre recepção técnica: o tema está sendo amplificado pela comunidade de tecnologia? Que objeções aparecem num lançamento? Quais alternativas são citadas por quem entende do assunto? É termômetro de conversa entre pares técnicos, não de adoção. Não responde receita, retenção, uso real ou comportamento fora daquele público — nem o que acontece depois que a thread esfria.

## Como o Unidata e o DataReview coletam

A coleta do Reddit é organizada em ações, não numa chamada única:

| Ação | Parâmetros | Observação |
|---|---|---|
| `posts` | `query`, `subreddit` (default `all`), `sort`, `limit` | busca textual ou por comunidade |
| `comments` | `postId`, `subreddit`, `limit` | comentários de um post |
| `subreddits` | `query`, `limit` | fase B |
| `user-about` | `username` | só com OAuth |

O eixo de ordenação aceita `hot`, `new`, `top` e `relevance`. A camada L3 usa `old.reddit.com` com sufixo `.json` e `search.json`; a L4 usa `praw` com OAuth. A diferença não é cosmética: **OAuth sustenta cerca de 100 requisições por minuto; sem OAuth, um IP de datacenter recebe 403.** O mesmo rótulo "reddit" descreve dois contratos com modos de falha distintos.

No cliente do DataReview, os padrões são ordenação `top`, 10 posts e 20 comentários; o catálogo genérico do laboratório registra limite padrão 25. São defaults de interfaces diferentes; nenhum é limite da fonte.

O Hacker News não tem OAuth no nosso contrato. A coleta usa três endpoints públicos da Algolia: `search`, `search_by_date` e `items/{storyId}` para comentários, todos em `hn.algolia.com/api/v1`. Os parâmetros são `query`, `sort` (`relevance` ou `date`), `limit` (1–100) e `storyId`; `tags` é fixo em `story`. A spec da fonte registra default 20; o catálogo do laboratório, 25 — divergência documentada.

A ordenação é hipótese de pesquisa, não detalhe de interface. `top` no Reddit tende a capturar o que a comunidade já digeriu; `new`, o que ainda não foi votado; `relevance`, o eixo textual; `comments`, o volume de conversa. No HN, `date` serve para pulso temporal e `relevance` para recuperação histórica. Trocar o sort sem registrar é trocar a pergunta sem avisar.

Há ainda a camada de consenso do Multifonte: quando a mesma entidade aparece em eixos diferentes, o pipeline preserva a ocorrência por eixo e pode exibir "consenso ×N". Repetição entre eixos costuma ser mérito; dentro do mesmo recorte, ruído. Para Reddit e HN, porém, a tabela de chaves de entidade não define uma chave própria — **lacuna conhecida**, especialmente para crossposts e reposts.

## O que vem no resultado

O `UniItem` normaliza as duas fontes no mesmo envelope: `id`, `source`, `kind`, `title`, `text`, `url`, `author`, `date`, `score` e `meta`.

| Fonte | `kind` | Campos | `meta` |
|---|---|---|---|
| Reddit | `post` | title, text, author, url, score, date | subreddit, numComments, upvoteRatio, query |
| Reddit | `comment` | text, author, score, date | postId, subreddit |
| HN | `story` | title, url, author, score, date | hnId, numComments, query |
| HN | `comment` | text, author, score, date | storyId, hnId |

Três consequências práticas.

Primeiro, `score` não é métrica universal. No Reddit é saldo de votos; no HN é `points`; num comentário é voto do comentário. A análise de arquitetura do laboratório recomenda exibir rótulo e unidade por fonte.

Segundo, o Reddit entrega `upvoteRatio` (0–1) e `numComments`; o HN entrega `numComments`, mas não uma proporção equivalente. Isso limita a controvérsia no HN ao par pontos × comentários.

Terceiro, o texto é truncado. O `selftext` do Reddit tem cap de 2000 caracteres no armazenamento, e comentários são coletados com profundidade 1 no MVP; no HN, o flatten é em profundidade, com cap de limite. O resultado contém a superfície da conversa, não a árvore inteira. A resposta em que alguém cede ou refina — a mais informativa — pode estar dois níveis abaixo.

## Por que as duas comunidades não são intercambiáveis

**Público.** O Reddit é muitos públicos sob o mesmo domínio: cada subreddit tem cultura, jargão e regras próprias, e a busca em `all` é dominada pelas comunidades grandes e anglófonas. O HN é um público: técnico, anglófono, com forte presença de fundadores, engenheiros e investidores. `all` e HN não são duas amostras do mesmo universo.

**Moderação.** No Reddit ela é local e heterogênea: cada comunidade define regras, remove posts e fecha threads. No HN é centralizada, com critérios próprios de ranqueamento e sinalização. O que sobrevive não é o que foi escrito; é o que foi permitido ficar.

**Formato.** O Reddit combina link, texto próprio, votos com proporção e threads aninhadas. O HN é predominantemente link + discussão, com pontos sem proporção. No Reddit, o post inicial carrega contexto; no HN, o contexto costuma vir no primeiro comentário.

**Viés de amplificação.** O HN amplifica lançamento de ferramenta para desenvolvedor e notícia de tecnologia. O Reddit amplifica o que a comunidade grande daquele subreddit considera relevante no dia. Nenhum dos dois amplifica o comprador silencioso ou quem nunca ouviu falar do produto. "O Reddit falou mais que o HN" não é achado: é uma medida de onde a conversa aconteceu.

## Análises possíveis — e o que é hipótese

As análises determinísticas dão um mapa do que é cálculo e do que é interpretação.

**Fato verificável (fórmula declarada):**

- `reddit-controversy-score`: `(1 - upvoteRatio) × log(numComments + 1)`.
- `reddit-engagement`: `score × log(numComments + 1)`.
- `reddit-word-freq`: TF sobre título, selftext e comentários.
- `hn-traction-score`: `points × numComments`.
- `hn-domain-links`: frequência de domínio em `url`, excluindo `news.ycombinator.com`.
- `hn-temporal-pulse`: stories por dia com `sort=date`.
- `hn-comment-depth-ratio`: comentários coletados ÷ `numComments`.

**Hipótese (leitura sobre o resultado):**

- Uma objeção recorrente indica conversa; prevalência é outra pergunta.
- O vocabulário de quem adotou difere do de quem rejeitou, e a diferença antecipa objeções de venda.
- A recepção no HN antecipa atenção em ferramentas de desenvolvedor, não receita.
- Duas comunidades que levantam a mesma objeção produzem evidência mais forte que uma. É triangulação, não prova.

**Lacuna:** não há, nos documentos consultados, medida de representatividade da amostra. Não sabemos que fração da comunidade leu, votou ou comentou. O índice composto de atenção descrito no material de estratégia é explicitamente uma simulação com pesos não validados.

As análises de IA — `community-narrative`, `pain-point-clustering` e `competitor-mentions` no Reddit; `hn-launch-reception`, `hn-tech-objections` e `hn-competitive-mentions` no HN — produzem síntese. Síntese é hipótese com boa redação. Toda saída precisa voltar ao comentário original antes de virar afirmação.

## Limites, viés e falhas

**JSON público não é API.** O caminho `.json` do Reddit e a API pública da Algolia não têm SLA contratual. Podem mudar, bloquear ou atrasar sem aviso. O HN via Algolia é índice de terceiro, com lag de indexação na ordem de minutos.

**Rate limit e bloqueio.** Reddit sem OAuth em IP de datacenter tende a 403; com OAuth, o teto documentado é cerca de 100 requisições por minuto. O contrato do DataReview prevê tratamento de erros de bloqueio sinalizando possível credencial. HN não exige chave, mas `limit` é 1–100 por requisição; parâmetros adicionais da Algolia não estão no nosso contrato.

**A busca encontra palavra, não tema.** Um termo na query só retorna o que contém aquele termo. Discussão com sinônimo, gíria ou outra língua fica fora — e o silêncio não aparece como erro.

**Viés de comunidade.** Autosseleção, idioma e horário de publicação afetam quem vê e quem vota. Não é ruído aleatório; é filtro sistemático.

**Moderação apaga evidência.** Post removido, comentário `[deleted]` e thread fechada alteram o resultado entre duas coletas do mesmo dia. A ausência precisa ser registrada, não lida como ausência de opinião.

**Duplicatas inflam consenso.** Crosspost no Reddit e repost de URL no HN fazem a mesma evidência aparecer várias vezes. Sem deduplicar por entidade, repetição vira coro — e a chave de entidade para essas fontes ainda não está definida.

**Score acumula com o tempo.** Um post antigo teve mais tempo de receber votos que um de ontem. Comparar scores sem janela é comparar exposição, não reação. E o topo é o mais lido, não o mais informativo.

## Checklist para usar comunidades numa pesquisa

- [ ] Formulei a pergunta como "que linguagem e objeções", não como "quanto".
- [ ] Escolhi o subreddit explicitamente e justifiquei por que não `all`.
- [ ] Registrei o `sort`, a data, a janela e a camada de coleta (L3 ou L4).
- [ ] Guardei as falhas: 403, timeout, thread removida, termo sem retorno.
- [ ] Declarei a profundidade dos comentários coletados.
- [ ] Li `score` como voto, com rótulo e unidade.
- [ ] Identifiquei crossposts e reposts antes de falar em consenso.
- [ ] Cruzei com uma fonte de natureza diferente — [GitHub]({{ '/github/' | relative_url }}), [Notícias]({{ '/noticias/' | relative_url }}) ou entrevistas.
- [ ] Classifiquei cada achado como fato, hipótese ou lacuna.

## Método e fontes

Este post usa `obsidian/projetos/unidata/reddit.md` e `hackernews.md` (ações, sorts, camadas, schema, análises); os stubs `reddit-2026-08-25.md` e `hackernews-2026-08-25.md`, sem detalhe operacional; `multifonte-duplicatas-e-consenso-2026-10-04.md` (overlap, dedup, consenso); `potencial-maximo-por-fonte.md`, seções `reddit` e `hackernews`; e `docker/md/analises-possibilidades-estrategias-fontes-datareview-unidata.md` — §4.5, §5, §6 e o bloco Public Attention & Narrative Intelligence.

A data de referência é **10/12/2026**. Parâmetros e fórmulas vêm da documentação local e do código citado nela, não de coleta executada agora.

## Limitações deste post e conclusão

Não executei coleta nesta rodada. Não medi rate limit, latência nem taxa de bloqueio; não confirmei se as rotas atuais correspondem à spec. Os números de limite são os documentados, e a divergência entre 20 e 25 no HN é o tipo de detalhe que uma execução real resolveria. Não há aqui contagem de upvotes como evidência, porque não houve coleta que a sustentasse.

O que fica: comunidade é lente de linguagem, não termômetro de mercado. Reddit e HN respondem bem a "como as pessoas falam sobre isso" e "o que elas objetam"; respondem mal a "quantas são" e "quanto vale". O dado mais valioso raramente está no topo — está no comentário com dois upvotes que explica o caso de borda, na thread que virou debate, no assunto que ninguém postou. Para achá-lo, é preciso sair da ordenação por voto e voltar ao texto.
