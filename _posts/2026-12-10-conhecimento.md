---
layout: post
title: "Conhecimento: Wikipedia, Wikidata, Open Library e Archive"
date: 2026-12-10 09:40:00 -0300
categories: [series, dados, pesquisa]
tags: [wikipedia, wikidata, open-library, internet-archive, coleta-de-dados, unidata]
author: "Orca (pesquisa), Emerson (revisão)"
description: "Wikipedia, Wikidata, Open Library e Internet Archive respondem a perguntas diferentes: como separar contexto de evidência e usar cada acervo sem transformá-lo em prova."
permalink: /conhecimento/
---

Pesquise o nome de uma empresa que você não conhece. A Wikipedia pode devolver uma definição curta, um artigo longo ou nenhuma página. A Wikidata devolve um Q-id, uma descrição e alguns aliases. A Open Library devolve livros — talvez não sobre a empresa, mas sobre o setor. O Internet Archive devolve uma versão antiga do site. Quatro respostas plausíveis para quatro perguntas que ninguém fez separadamente.

O erro começa quando alguém soma as quatro e chama o resultado de dossiê. A tese deste post: **Wikipedia é ponto de partida, não prova; Wikidata é grafo, não verdade; Open Library e Internet Archive são catálogo e memória, não censo**. Cada fonte responde a uma pergunta diferente, com um contrato diferente.

## O que cada fonte responde — e o que não responde

| Fonte | Responde | Não responde |
|---|---|---|
| **Wikipedia** | O que se diz que isto é; existência, extensão, seções, última edição, links internos | Se é importante, se há demanda, se a definição está correta |
| **Wikidata** | Identidade estável (Q-id), relações, aliases, sitelinks | Se a claim é verdadeira; se o grafo está completo |
| **Open Library** | O que foi publicado: obras, autores, edições, ISBN, assuntos | O que as pessoas leram, compraram ou recomendaram |
| **Internet Archive** | O que existia: versões de páginas, livros, áudio, vídeo | A web inteira; a verdade da época; continuidade |

A Wikipedia responde pela **definição canônica e pelo estado da discussão**. É vocabulário compartilhado e porta de entrada para as referências do verbete. Mas notoriedade varia por idioma: ausência não prova irrelevância; presença não prova relevância.

A Wikidata responde pela **identidade e pela conexão**. O Q-id é uma chave de linked data, mas uma claim é afirmação com referências e qualificadores, não fato auditado.

A Open Library responde pelo **catálogo bibliográfico**: obra, autor, ano, edições, ISBN e disponibilidade de leitura. Não é censo de leitura; a nota, quando existe, é de amostra voluntária.

O Archive responde pela **persistência e pela versão**. É a fonte da mudança, não apenas do estado. Mas o acervo é seletivo: robots, remoções, paywalls, login e JavaScript deixam buracos. Um snapshot é uma cópia datada do que o rastreador viu.

## Como o Unidata e o DataReview coletam

**Wikipedia.** O coletor do Unidata usa a **OpenSearch** da MediaWiki (`{lang}.wikipedia.org/w/api.php`, `action=opensearch`), com `limit` de até 50 por requisição. Devolve título, descrição e URL; o item nasce como `kind: wiki`, com `score` posicional (`limit - índice`), ordenação de coleta, não relevância. O catálogo declara `lang` (`pt`, `en`, `es`, `fr`) e dois slots: `wiki_pt`, limite 20, habilitado; `wiki_en`, limite 20, desabilitado.

A auditoria do DataReview descreve um caminho mais rico: busca com snippet, artigo completo via `prop=extracts`, timestamp da última edição, `pageid`, categorias, links internos, infobox e imagens. Categorias, links e imagens aparecem como **disponíveis**, não coletados. A fonte oferece mais do que o coletor entrega.

**Wikidata.** A coleta usa `wbsearchentities`: label ou Q-id, descrição, `concepturi`, `entityId` e aliases. O catálogo declara busca com limite 30, desabilitada. Claims (`wbgetclaims`) e SPARQL estão **disponíveis, não implementados**; o idioma está fixo em português. O coletor entrega a porta do grafo, não o grafo.

**Open Library.** A Search API (`openlibrary.org/search.json`) devolve título, até oito `subjects`, até três autores, ano da primeira publicação, nota média, contagem de avaliações, mediana de páginas, número de edições, disponibilidade de ebook/fulltext, capa (`cover_i`) e idiomas. Os documentos divergem: o catálogo do Unidata diz que o coletor Python não existe; a auditoria do DataReview descreve a coleta como implementada. O resultado é um **`book`**, não estatística de leitura.

**Internet Archive.** A coleta usa o advanced search (`archive.org/advancedsearch.php`), com `identifier`, `title`, `creator`, `year`, `mediatype`, `downloads`, `description`, `subject` e `collection`; teto de 50 e `downloads` como `score`. Metadata por item, full-text e **Wayback/CDX** estão listados como disponíveis, não implementados. A coleta atual é de itens do acervo, não de versões da web.

**Pageviews.** São fontes separadas. O `wikitop` lista até 100 artigos mais lidos por dia e projeto, com data padrão D-2 pela defasagem da API. O `wikiviews` monta a série diária de **um** artigo, janela padrão de 30 dias. Nenhuma exige chave. Elas medem atenção, não importância: um verbete sobe porque virou notícia.

## O que vem no resultado

O contrato é o `UniItem`. Para este conjunto, três tipos bastam:

| `kind` | Origem | Campos | `meta` |
|---|---|---|---|
| `article` | Wikipedia | `title`, `text` (extract), `url`, `date` (timestamp) | `pageid`, `wordcount`, `lang` |
| `book` | Open Library | `title`, `author`, `date` (1ª publicação), `score` (nota) | `subjects`, `editions`, `covers`, `iaKeys`, `languages` |
| `document` | Internet Archive | `title`, `text` (descrição), `url`, `author`, `date` (ano), `score` (downloads) | `identifier`, `mediatype`, `subject`, `collection` |

A Wikidata deveria produzir um `entity` com Q-id, label, descrição, aliases e sitelinks. O catálogo, porém, aponta `article` como `UniSourceId` da fonte. Não é cosmético: artigo pede texto; entidade pede identidade.

Há ainda um problema de semântica: `date` não significa a mesma coisa em cada linha. Na Wikipedia é a última edição; na Open Library, o ano da primeira publicação; no Archive, o ano declarado do item. Sem isso, qualquer linha do tempo com as três é ficção.

## Contexto não é evidência

A Wikipedia ajuda na **desambiguação**: saber se o nome é empresa, fundador, produto ou cidade. A Wikidata, na **identidade**: o Q-id sobrevive a grafia, aquisição e tradução. A Open Library, no **mapa do campo**: quem escreveu, quando, com que vocabulário. O Archive, na **mudança**: duas capturas revelam reposicionamento, preço e promessa.

Tudo isso vira muleta quando o artigo é citado como prova de que o mercado existe, o pageview é lido como demanda, a claim é repetida sem abrir a referência, a contagem de livros é tratada como tamanho de público, ou o snapshot é tratado como retrato fiel da época.

A regra: **a fonte de conhecimento fornece contexto, hipótese e vocabulário; a evidência está nas referências que ela cita ou nos dados que ela não substitui**. Se o verbete afirma que a empresa foi fundada em 2014, a evidência é a fonte citada, não o verbete. Sem citação, é pista.

## Análises possíveis

- **Contexto e entidades**: definição, aliases e Q-id antes de interpretar notícia, review ou post; categorias e `subjects` como taxonomia inicial.
- **Linha do tempo**: frescor (`wiki-freshness`), extensão (`wiki-article-length`), seções (`wiki-section-tree`, fase B), diferença pt/en (`wiki-multilingual-diff`), pageviews e capturas do Archive em torno de um evento.
- **Cobertura**: densidade de verbetes por idioma, de obras na Open Library e de itens no Archive. Mede a cobertura **da fonte**, não o tamanho do fenômeno.

**Fato verificado** nos arquivos locais: a Wikipedia do Unidata busca via OpenSearch; a Wikidata entrega entidade e aliases; Open Library e Archive têm coletores descritos na auditoria, mas não implementados no catálogo Python; pageviews vêm de fontes separadas; os tetos de 50, 30 e 100 itens estão declarados.

**Hipótese**: a evolução do verbete acompanha a atenção pública; o crescimento do catálogo, o interesse editorial; a densidade de capturas, a relevância institucional. Nenhuma se sustenta sem uma segunda fonte.

**Lacuna**: não há análise de validade comparando cobertura da Wikipedia com demanda real, nem estudo de viés por idioma. Também não há coletor para o grafo da Wikidata, para edições da Open Library ou para o CDX.

## Limites, viés e falhas

- **Cobertura por idioma**: a auditoria fala em 40+ idiomas, mas profundidade e notoriedade variam. O verbete em português pode ser resumo, tradução parcial ou texto independente.
- **Edição e deriva**: o artigo muda; o timestamp salva a coleta de uma ilusão de estabilidade, não congela o texto.
- **Pageviews**: incluem robôs e acessos automatizados; a API permite separar `agent`, mas o caminho implementado usa `all-agents`. Há defasagem de dois dias e a série cobre uma janela, não o histórico.
- **Wikidata**: claim não é verdade; referência não é auditoria. O grafo serve para identidade e relação, não para inferir consenso. O idioma fixo limita o matching.
- **Open Library**: catálogo não é censo. Edições incompletas, ISBN reutilizado, notas esparsas e cobertura desigual. Ausência de um livro não prova que ele não exista.
- **Archive**: não é a web inteira. Paywalls, login, JavaScript e remoções deixam buracos. A data do snapshot é a da captura, não a da publicação.
- **Licenças**: Wikipedia é CC BY-SA; Wikidata é CC0; metadados de terceiros têm termos próprios. Citar é obrigação.
- **Operação**: tetos de 50 por busca, 30 na Wikidata, 100 artigos por dia no `wikitop` e um artigo por coleta no `wikiviews`. Rate limit não é SLA. Ausência pode ser vazio, bloqueio ou erro.

## Checklist para usar conhecimento numa pesquisa

- [ ] A pergunta é de definição, identidade, catálogo, memória ou atenção? Escolhi a fonte.
- [ ] Registrei idioma, projeto, data e endpoint.
- [ ] Abri as referências do verbete antes de tratar a afirmação como fato.
- [ ] Usei o Q-id (ou título + idioma) como chave, não o nome solto.
- [ ] Separei data de edição, de publicação e de captura.
- [ ] Tratei pageview como atenção, não demanda.
- [ ] Tratei catálogo como cobertura da fonte, não tamanho do mercado.
- [ ] Verifiquei se o coletor entrega o que o catálogo promete.
- [ ] Documentei o que ficou de fora.
- [ ] Cruzei com uma fonte independente antes de concluir.

## Método e fontes

Escrito a partir de leitura local, sem coleta ao vivo: `obsidian/projetos/unidata/wikipedia.md`, `wikipedia-2026-08-25.md`, `openlibrary-2026-08-25.md`, `internet-archive-2026-08-25.md`, as seções `wikipedia`, `wikidata`, `openlibrary`, `archive`, `wikitop` e `wikiviews` de `potencial-maximo-por-fonte.md`, e `tipos-de-dados-por-fonte.md`; os YAML em `docker/apps/unidata/catalog/collect/sources/`; `wikipedia.py`; as auditorias `knowledgePackages.ts` e `media.ts`; e o §15 de `analises-possibilidades-estrategias-fontes-datareview-unidata.md`.

Data de referência: **10/12/2026**. Limites e status valem para os arquivos lidos e podem ter mudado.

## Limitações deste post

Não executei coleta. Os limites são declarados no catálogo e na auditoria, não rendimentos observados. Os stubs de Open Library e Archive são curtos; parte do detalhe vem do código de auditoria, que é evidência de contrato, não de produção. Não avaliei licenças caso a caso nem a qualidade editorial dos verbetes.

## Conclusão

Wikipedia, Wikidata, Open Library e Archive são quatro lentes com focos distintos. A primeira diz o que se afirma que algo é; a segunda, como se conecta; a terceira, o que foi publicado; a quarta, o que existia antes. Nenhuma diz o que fazer com isso.

A disciplina é não deixar a lente virar prova. Use a enciclopédia para formular a pergunta, o grafo para identificar a entidade, o catálogo para mapear o campo e o arquivo para observar a mudança. A resposta quase sempre estará em outra fonte — é isso que separa [contexto de evidência]({{ '/anatomia-das-fontes/' | relative_url }}). O próximo passo, com metadado e texto completo, é a fonte [Acadêmico]({{ '/academico/' | relative_url }}).
