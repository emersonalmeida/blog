---
layout: post
title: "Anatomia das fontes: por que coletar é um problema de design"
date: 2026-12-10 10:00:00 -0300
categories: [series, dados, pesquisa]
tags: [coleta-de-dados, fontes, data-review, unidata, pesquisa, metodologia]
author: "Orca (pesquisa), Emerson (revisão)"
description: "Abrir a caixa de uma fonte de dados: o que ela responde, o que ela esconde, quanto custa e por que a maioria das pesquisas confunde a API com a realidade. Índice da série Anatomia das Fontes."
permalink: /anatomia-das-fontes/
---

Toda pesquisa de produto começa com uma pergunta simples: *quantas pessoas usam isso?* A resposta parece estar a um endpoint de distância. Você chama uma API, recebe uma lista, conta os resultados e chama de dado. O problema é que a lista não é o mundo: é o que uma empresa, um algoritmo e um conjunto de limites decidiram devolver naquele minuto.

Este post abre a série **Anatomia das Fontes**. A tese é desconfortável e útil: **uma fonte de dados não é uma API; é um contrato editorial** — com pergunta, cobertura, viés, custo, latência e silêncios. Quem trata a API como realidade não coleta evidência: coleta a si mesmo.

## O que uma fonte responde (e o que ela não responde)

A pergunta "o que o Google Trends diz sobre esta marca?" é mal formulada. Trends não diz quantas buscas uma marca recebeu. Ele diz o **interesse relativo** de um termo dentro de uma janela, normalizado em uma escala de 0 a 100. É uma informação valiosa — e incompatível com "volume".

O mesmo vale para quase tudo:

- **Suggest** captura intenção antes da busca, mas não mede demanda.
- **SERP** mostra o que um motor decidiu ranquear, não o que existe.
- **YouTube** mostra atenção e linguagem, mas o contador de views não é audiência.
- **App Stores** mostram reviews de quem se deu ao trabalho de escrever, não de todos os usuários.
- **GitHub** mostra adoção visível de código, não uso real.
- **Reddit e Hacker News** mostram comunidades, não mercado.
- **Wikipedia** é ponto de partida, não prova.
- **arXiv** é preprint, não consenso.

Cada fonte tem um recorte. A série existe para tornar esse recorte explícito.

## As quatro camadas que a maioria mistura

No DataReview e no Unidata, a coleta é separada em quatro camadas. A confusão entre elas é a origem da maior parte dos erros de interpretação.

| Camada | Pergunta | Exemplo |
|---|---|---|
| **Configuração** | O que queremos coletar? | "100 vídeos, em pt-BR, dos últimos 30 dias" |
| **Coleta** | O que efetivamente aconteceu? | "87 vídeos encontrados, 3 requisições, 1 falha" |
| **Resultado** | O que temos disponível? | "87 registros, 60 com transcrição" |
| **Análise** | O que isso permite afirmar? | "o tema cresceu entre os criadores, não necessariamente no público" |

Quando a configuração promete o que a coleta não entrega, o resultado vira uma ficção auditável. A interface mostra "100", o relatório mostra "100", e a análise esquece que 13 itens nunca existiram.

## O contrato de uma fonte

Para cada fonte da série, vamos fazer as mesmas seis perguntas:

1. **Pergunta**: que pergunta de pesquisa ela consegue responder?
2. **Cobertura**: o que entra e o que fica de fora?
3. **Viés**: quem é beneficiado e quem desaparece?
4. **Custo**: quanto custa em requisições, tempo, chave e manutenção?
5. **Limite**: o que a fonte não entrega nem com configuração máxima?
6. **Validação**: como saber que o resultado não é artefato da coleta?

Essas seis perguntas são o contrato. Se uma fonte não passa por elas, ela ainda pode ser útil — mas não pode ser citada como se fosse o mundo.

## O mapa da série

| # | Post | Pergunta central |
|---|---|---|
| 0 | **Anatomia das fontes** (este) | Por que coletar é um problema de design? |
| 1 | [Suggest]({{ '/suggest/' | relative_url }}) | O que as pessoas começam a digitar antes de buscar? |
| 2 | [Trends]({{ '/trends/' | relative_url }}) | O interesse relativo subiu, caiu ou só mudou de escala? |
| 3 | [SERP]({{ '/serp/' | relative_url }}) | O que um motor de busca decidiu mostrar — e por quê? |
| 4 | [YouTube]({{ '/youtube/' | relative_url }}) | O que a atenção em vídeo revela sobre linguagem e objeções? |
| 5 | [App Stores]({{ '/app-stores/' | relative_url }}) | O que a voz do usuário em quatro lojas permite comparar? |
| 6 | [GitHub]({{ '/github/' | relative_url }}) | O que "adoção" significa quando stars não são uso? |
| 7 | [Reddit + Hacker News]({{ '/comunidades/' | relative_url }}) | O que uma comunidade fala — e o que ela nunca fala? |
| 8 | [Notícias]({{ '/noticias/' | relative_url }}) | Onde termina o evento e começa o enquadramento? |
| 9 | [Acadêmico]({{ '/academico/' | relative_url }}) | O que o metadado cobre e o que o texto completo esconde? |
| 10 | [Conhecimento]({{ '/conhecimento/' | relative_url }}) | Quando a enciclopédia é contexto e quando vira muleta? |

A ordem não é um ranking de importância. É uma ordem de **distância da pergunta original**: das fontes mais próximas da intenção (suggest, trends, SERP) às mais distantes e mediadas (acadêmico, conhecimento).

## Como ler os números desta série

Três convenções valem para todos os posts:

1. **Data de consulta**: limite de API, preço e cobertura mudam. Todo número precisa de data.
2. **Versão**: "YouTube" não é uma coisa; é API oficial, innertube e scrape, com contratos diferentes.
3. **Ausência é dado**: uma fonte que devolve 0 itens pode estar vazia, bloqueada, mal configurada ou fora do ar. O silêncio precisa ser explicado.

Sempre que possível, os posts separam **fato verificado**, **hipótese** e **lacuna**. Essa distinção é o que diferencia uma pesquisa profissional de uma lista de opiniões bem formatadas.

## O que esta série não é

- Não é um tutorial de API. A documentação oficial muda mais rápido do que um post.
- Não é um ranking de ferramentas. Cada fonte responde a uma pergunta diferente.
- Não é uma defesa do DataReview ou do Unidata. É uma leitura crítica do que eles coletam — inclusive das falhas.

## Método e fontes

Este post e os seguintes usam como base:

- `docker/md/analises-possibilidades-estrategias-fontes-datareview-unidata.md` — análise por fonte e por categoria, com configurações, resultados e lacunas.
- `obsidian/projetos/unidata/catalogo-mestre.md` — 51 famílias, prioridade de coleta, chaves e saúde.
- `obsidian/projetos/unidata/tipos-de-dados-por-fonte.md` e `potencial-maximo-por-fonte.md` — o que cada fonte oferece no máximo e o que falta.
- Specs por fonte em `obsidian/projetos/unidata/` (suggest, serp, youtube, github, reddit, hackernews, gnews, arxiv etc.).
- Documentação oficial dos provedores, consultada quando o dado é volátil (limites, preços, endpoints).

A data de referência desta rodada é **10/12/2026**. Onde o dado é de outra data, o post diz.

## Limitações

- A série cobre as **famílias prioritárias** do catálogo, não as 51 individualmente. Cada família pode render subposts por provedor.
- Os números de limite e custo são os documentados no ambiente local e nos provedores na data de consulta; não são garantia de disponibilidade futura.
- O foco é pesquisa de produto, mercado e conteúdo. A série não cobre compliance, LGPD ou aquisição de dados pessoais.

## Conclusão

Coletar não é apertar um botão. É decidir **o que vale a pena saber**, aceitar o que a fonte não sabe e registrar o que ficou de fora. A fonte é um contrato; a análise é a interpretação desse contrato. Quando as duas coisas se confundem, o dado vira decoração.

Nos próximos posts, abrimos uma fonte por vez. A primeira é a mais barata e a mais subestimada: o autocomplete.
