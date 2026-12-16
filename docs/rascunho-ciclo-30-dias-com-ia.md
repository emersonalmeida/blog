# Rascunho interno: ciclo de 30 dias com IA

**Data:** 16/12/2026  
**Estado:** substituído antes do push. Este arquivo não é post. A pasta `docs/` está no `exclude` do Jekyll.  
**Publicado no lugar dele:** [`_posts/2026-12-16-ia-acelera-produto-inteiro.md`](../_posts/2026-12-16-ia-acelera-produto-inteiro.md), permalink `/ia-acelera-produto-inteiro/`.  
**Origem no Git:** commit `b533f37`, arquivo `_posts/2026-12-16-da-conversa-ao-produto-em-30-dias.md`. O commit foi emendado no mesmo dia. O texto abaixo é a cópia integral desse rascunho, para o conteúdo não depender do reflog.

O rascunho propunha um método de 30 dias a partir da conversa de 4 de outubro de 2026. A versão publicada compara experimentos e trata o prazo como protocolo de medição. Os dois textos partem da mesma pergunta. Só o segundo está em `_posts/`.

## Cópia integral

---
layout: post
title: "Da conversa ao produto: um ciclo de 30 dias com IA"
date: 2026-12-16 15:40:00 -0300
categories: [design, produto, processo]
tags: [inteligencia-artificial, chatgpt, codex, pesquisa, product-design, validacao]
description: "Um método de 30 dias para usar IA da pesquisa ao acompanhamento de um produto pequeno, com evidências e decisões humanas em cada etapa."
permalink: /da-conversa-ao-produto-em-30-dias/
author: "Emerson (pergunta e direção), Codex (pesquisa e redação)"
---

Em outubro de 2026, uma pergunta abriu esta pesquisa: como aproveitar um mês de ferramentas de IA para pesquisar, desenhar, desenvolver, lançar e acompanhar um produto? A resposta mais útil que encontrei não foi uma lista de recursos. Foi um limite: **escolher um problema pequeno e concluir um ciclo inteiro de aprendizagem**.

Este texto propõe um método para fazer isso em 30 dias. É um plano de trabalho, não o relato de um produto lançado. A tese é que a IA ajuda a atravessar etapas com menos atrito, mas o avanço de uma etapa à seguinte deve depender de evidências produzidas fora da conversa: fontes conferidas, pessoas observadas, software funcionando e resultados medidos.

## Começar pela decisão, não pela ferramenta

Uma conversa pode produzir dez ideias plausíveis em minutos. Isso não mostra que alguma delas resolve um problema real. Antes de abrir o editor, escreva quatro frases:

1. **Público:** quem enfrenta o problema?
2. **Tarefa:** o que essa pessoa tenta fazer?
3. **Dificuldade:** onde ela perde tempo, comete erros ou desiste?
4. **Resultado:** que mudança observável indicaria melhora?

Por exemplo, “ajudar pesquisadores a organizar fontes” ainda é amplo. “Permitir que alguém compare cinco fontes e registre por que confiou em cada uma” já descreve uma tarefa testável. A IA pode ajudar a formular alternativas e perguntas de entrevista. A existência da dificuldade precisa ser conferida com pessoas ou registros reais.

## Um ciclo com entregas verificáveis

| Período | Trabalho | Evidência para avançar |
|---|---|---|
| Dias 1–7 | Definir problema, reunir fontes e conversar com possíveis usuários | Registro das fontes, das conversas e do problema observado |
| Dias 8–12 | Desenhar o fluxo e um protótipo pequeno | Pessoas conseguem tentar a tarefa; dúvidas e falhas ficam anotadas |
| Dias 13–21 | Implementar a tarefa principal | Código revisado, testes relevantes e fluxo executável |
| Dias 22–27 | Colocar o piloto em uso | Ambiente publicado, eventos de uso e feedback registrados |
| Dias 28–30 | Corrigir o maior obstáculo e documentar | Comparação entre a hipótese inicial e o que foi observado |

Os períodos são uma restrição de escopo, não uma promessa de prazo. Se a pesquisa não encontrar o problema, a decisão correta pode ser trocar de hipótese. Se o protótipo confundir as pessoas, vale corrigir o fluxo antes de ampliar o código.

## O papel da IA em cada etapa

**Na pesquisa**, peça à IA que organize perguntas, encontre discordâncias entre fontes e marque afirmações sem referência. Guarde links e datas de consulta. Uma persona simulada pode ajudar a ensaiar uma entrevista, mas não substitui uma pessoa do público.

**No design**, use a conversa para enumerar caminhos, textos, estados vazios, erros e recuperação. Coloque o protótipo diante de pessoas e observe a tarefa. A aparência da tela não informa, sozinha, se o fluxo é compreensível.

**No desenvolvimento**, dê ao agente um objetivo delimitado: tarefa, arquivos relevantes, critérios de aceitação e comando de verificação. Revise o diff e execute os testes que realmente cobrem o risco da mudança. A orientação de treinamento do [Codex](https://developers.openai.com/training/codex) também coloca a verificação e a revisão das alterações no fluxo de trabalho.

**No lançamento**, peça ajuda para preparar instruções, perguntas frequentes e uma lista de observações. Depois confira o produto publicado como usuário. Separe defeitos, dúvidas e pedidos de funcionalidades.

**No acompanhamento**, volte à hipótese inicial. Quantas pessoas tentaram a tarefa? Em que ponto pararam? O que relataram? Um contador isolado não explica a causa; combine registros de uso com observação e conversa.

## Onde guardar o contexto

Um [Projeto no ChatGPT](https://help.openai.com/en/articles/10169521-projects-in-chatgpt) pode reunir conversas, arquivos e instruções do mesmo trabalho. Para o código, um repositório Git guarda alterações e decisões de implementação. Um `AGENTS.md` curto pode dizer ao agente como validar o projeto e quais convenções seguir. O importante é manter os artefatos verificáveis próximos da decisão que ajudaram a tomar: notas de pesquisa, protótipos, testes, versões e resultados.

Também é preciso separar produtos de custos. A [cobrança do ChatGPT e da API](https://help.openai.com/en/articles/9039756-managing-your-work-in-the-api-platform-with-projects) é tratada separadamente. Antes de planejar um produto com IA integrada, confirme os limites e custos disponíveis na sua conta. É possível usar IA para construir o produto sem incluir um modelo no produto final.

## Um registro simples ao fim de cada semana

Ao fechar cada etapa, escreva cinco linhas:

- **Pergunta:** o que tentávamos descobrir?
- **Ação:** o que foi feito de fato?
- **Evidência:** onde estão as fontes, testes ou observações?
- **Decisão:** o que mudou no plano e por quê?
- **Limite:** o que ainda não sabemos?

Esse registro evita que uma resposta convincente da IA vire, por repetição, um “fato” do projeto. Também fornece matéria-prima para um estudo de caso honesto: a história deixa de ser “usei IA em tudo” e passa a mostrar quais decisões melhoraram graças ao que foi observado.

## Origem e limites deste método

O ponto de partida foi a conversa [“Estratégias OpenAI ChatGPT Codex”](https://chatgpt.com/c/6ac2e498-b368-83e9-be00-d5db6328857f), iniciada em 4 de outubro de 2026. A pergunta abrangia pesquisa, design, desenvolvimento, entrega e monitoramento durante um mês de assinatura. A resposta propôs um projeto pequeno e um roteiro de 30 dias. Este post recorta essa proposta e confere apenas as capacidades de organização do ChatGPT, o fluxo de revisão do Codex e a separação de cobrança nas fontes oficiais citadas acima.

Não há, nesta conversa, entrevistas, protótipo testado, produto lançado ou métricas de resultado que comprovem a eficácia do roteiro. A duração de cada etapa é uma hipótese operacional. O teste real do método começa quando um projeto concreto percorre o ciclo e registra também o que não funcionou.
