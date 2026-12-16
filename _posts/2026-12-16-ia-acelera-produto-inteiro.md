---
layout: post
title: "IA acelera um produto inteiro ou só tarefas isoladas?"
date: 2026-12-16 15:40:00 -0300
categories: [design, produto, pesquisa]
tags: [inteligencia-artificial, product-design, desenvolvimento, experimento, produtividade]
description: "Quatro experimentos mostram ganhos e perdas diferentes com IA. Um protocolo de 30 dias ajuda a medir tempo, qualidade e resultado no ciclo de produto."
permalink: /ia-acelera-produto-inteiro/
author: "Emerson (pergunta e direção), Codex (pesquisa e redação)"
---

Em 4 de outubro de 2026, comecei com uma pergunta ampla: como usar um mês de ChatGPT e Codex para pesquisar, desenhar, desenvolver, lançar e acompanhar um produto? A primeira resposta virou um roteiro de 30 dias. Parecia útil, mas deixava uma questão sem resposta: **um agente que acelera uma tarefa também encurta o caminho até um produto que funciona?**

Minha tese, depois de comparar experimentos, é mais estreita: **o ganho da IA depende da tarefa e do que se mede**. Tempo para editar uma interface, número de tarefas concluídas e tempo até uma mudança aceita em um repositório são resultados diferentes. Nenhum deles, sozinho, demonstra que um produto resolveu um problema de alguém.

## O que quatro experimentos mediram

| Estudo | Contexto e medida | Resultado relatado | O que o número não mede |
|---|---|---|---|
| [Peng et al., 2023](https://www.microsoft.com/en-us/research/publication/the-impact-of-ai-on-developer-productivity-evidence-from-github-copilot/) | Desenvolvedores implementaram um servidor HTTP em JavaScript; tempo de conclusão | Grupo com Copilot concluiu a tarefa 55,8% mais rápido | Descoberta do problema, manutenção e uso em produção |
| [Cui et al., 2026](https://pubsonline.informs.org/doi/10.1287/mnsc.2025.00535) | Três experimentos de campo, 4.867 desenvolvedores; tarefas concluídas | Acesso ao assistente elevou em 26,08% o número de tarefas concluídas na análise combinada | Valor dessas tarefas para usuários e qualidade ao longo do tempo |
| [Becker et al., 2025](https://arxiv.org/abs/2507.09089) | 16 mantenedores experientes, 246 tarefas em projetos open source conhecidos; tempo de conclusão | Permitir IA aumentou o tempo em 19% | Equipes iniciantes, outros tipos de tarefa e ferramentas posteriores a 2025 |
| [Estudo de design com Figma Make, 2026](https://arxiv.org/abs/2609.26725) | 50 designers e 50 gerentes de produto editaram uma interface em três tarefas padronizadas | Tempo médio por tarefa concluída caiu cerca de 20%; entre designers, o ganho agregado não foi estatisticamente significativo | Descoberta de necessidades e qualidade avaliada por usuários reais |

Os estudos não são quatro medições do mesmo fenômeno. O primeiro mede uma tarefa de programação delimitada. O segundo conta tarefas em empresas. O terceiro acompanha trabalho real em repositórios maduros. O quarto mede edição de interfaces a partir de uma referência visual. Comparar os percentuais como se fossem votos a favor ou contra a IA apagaria justamente o que os experimentos ensinam.

Há outro detalhe na pesquisa com Figma Make: a probabilidade de concluir a tarefa mais complexa, criar a interação de comentários, aumentou 19,9 pontos percentuais no grupo com IA. Para as duas tarefas mais simples e para a média das três, a diferença de conclusão não foi estatisticamente significativa. Os autores também observam que avaliações de qualidade vieram dos próprios participantes; faltou uma avaliação independente de qualidade visual, acessibilidade e alinhamento ao sistema de design. Assim, “mais rápido” ainda não significa “melhor para quem usa”. [Fonte e método](https://arxiv.org/abs/2609.26725).

## Uma descoberta incômoda: sensação de velocidade não é velocidade

No experimento da METR, os participantes previram que a IA reduziria o tempo em 24%. Depois de usar as ferramentas, ainda estimaram uma redução de 20%. A medição encontrou **19% mais tempo** nas tarefas com IA. O estudo não prova que a IA sempre atrasa o desenvolvimento; mostra que a percepção do próprio ganho pode errar até entre pessoas experientes. [Leia o experimento](https://arxiv.org/abs/2507.09089).

Isso muda uma prática comum: perguntar “a IA ajudou?” no fim da sessão serve para registrar a experiência, mas não substitui cronômetro, critério de conclusão e revisão do resultado. Também explica por que um mês cheio de prompts e protótipos pode produzir muito material sem produzir uma solução usada.

## Um modelo para medir o ciclo completo

Para um produto pequeno, separo cinco resultados que podem divergir:

1. **Velocidade local:** minutos para concluir uma tarefa definida.
2. **Correção:** proporção de tarefas que passam por critérios escritos antes da execução.
3. **Retrabalho:** minutos para corrigir erros encontrados após a primeira entrega.
4. **Entrega:** tempo entre escolher o problema e disponibilizar um fluxo utilizável.
5. **Valor observado:** pessoas do público conseguem concluir a tarefa e relatam melhora concreta?

As quatro pesquisas acima informam sobretudo velocidade e volume de trabalho concluído. Para julgar um produto, é necessário medir também correção, retrabalho, entrega e uso. Essa é uma **proposta de avaliação**, derivada da diferença entre os desfechos dos estudos; não é uma escala validada pelos autores.

## Um experimento de 30 dias que o leitor pode reproduzir

Escolha **uma tarefa de usuário** e uma entrega pequena. Exemplo: permitir que alguém registre uma fonte, sua data e o motivo de confiança nela. Antes de usar IA, escreva o problema, a pessoa a observar, o critério de sucesso e o que faria você abandonar a ideia.

### Dias 1–7: descobrir o problema

Reúna registros existentes e converse com pessoas que executam a tarefa. Use IA para propor perguntas e encontrar lacunas nas notas. Registre a origem de cada afirmação. Uma “entrevista” simulada por modelo não conta como evidência do público.

**Saída:** problema reescrito com exemplos observados, fontes consultadas e dúvidas abertas.

### Dias 8–12: comparar maneiras de trabalhar

Escolha **quatro pares de tarefas equivalentes**, por exemplo dois conjuntos de cinco notas para organizar, dois fluxos de mesma complexidade para redigir e duas telas com mudanças semelhantes. Defina antes o que significa “concluída”. Em cada par, sorteie qual tarefa será feita com IA e alterne a ordem das condições entre pares; registre tempo total, prompts, espera e correções. Se puder, peça a outra pessoa para avaliar os resultados sem saber qual condição os produziu.

Com quatro pares, não se obtém uma estimativa geral confiável do efeito da IA; familiaridade com a tarefa e diferenças residuais entre os pares ainda podem distorcer a comparação. O objetivo é encontrar **onde, no seu contexto, ela parece ajudar ou atrapalhar**, para escolher uma medição melhor na rodada seguinte.

### Dias 13–21: construir e testar

Implemente apenas o fluxo principal. Para cada mudança, registre o tempo até passar pelos critérios de aceitação, inclusive leitura do código gerado, testes e correções. Peça a pessoas do público que tentem a tarefa sem orientação. Anote falhas observadas, não apenas opiniões sobre a aparência.

**Saída:** versão executável, resultados dos testes e lista de problemas priorizada pela dificuldade causada ao usuário.

### Dias 22–30: disponibilizar, observar, decidir

Publique um piloto para um grupo pequeno. Conte tentativas e conclusões da tarefa; registre onde houve abandono e o que as pessoas disseram. Faça uma melhoria ligada ao obstáculo mais frequente. Compare o resultado com a hipótese inicial e documente o que permaneceu incerto.

**Saída:** uma decisão fundamentada: continuar, mudar o fluxo ou parar. O prazo de 30 dias é uma restrição de escopo proposta, não um resultado demonstrado pelos estudos.

## Como registrar os dados sem se enganar

Uma tabela simples basta:

| Tarefa | IA? | Critério de conclusão | Tempo total | Correções | Avaliação independente |
|---|---|---|---:|---:|---|
| Ex.: organizar cinco fontes | Sim/Não | Cinco fontes com URL, data e justificativa | Minutos | Minutos | Passou/Não passou e motivo |

Não some “linhas de código”, “telas criadas” e “entrevistas feitas” em um índice único. As unidades não são equivalentes. Separe também **observação** (“três pessoas não encontraram o botão”), **interpretação** (“o rótulo pode estar confuso”) e **decisão** (“trocar o rótulo e testar novamente”).

## O que podemos concluir — e o que falta

Há evidência experimental de que IA acelera **algumas tarefas** de código e design. Há também evidência experimental de que ela pode atrasar trabalho de manutenção em projetos conhecidos. As diferenças de população, ferramenta, tarefa e medida impedem uma resposta universal. O [relatório DORA 2025](https://research.google/pubs/dora-2025-state-of-ai-assisted-software-development-report/), baseado em entrevistas e respostas de quase 5.000 profissionais, descreve a IA como amplificadora das condições de trabalho existentes; por ser um levantamento observacional, ele não resolve sozinho a questão causal.

A aplicação prática é escolher antes o resultado que importa e medir o ciclo inteiro. Se a IA reduzir o tempo para desenhar uma tela, mas aumentar retrabalho ou não melhorar a tarefa do usuário, o ganho local não chegou ao produto. Se liberar tempo para conversar com pessoas, testar alternativas e corrigir falhas, esse tempo pode ter mais valor que gerar mais entregáveis.

**Origem e escopo.** Este post parte da [conversa de 4 de outubro de 2026](https://chatgpt.com/c/6ac2e498-b368-83e9-be00-d5db6328857f). A comparação dos estudos e o protocolo foram preparados em 16 de dezembro de 2026. O experimento de 30 dias ainda **não foi executado**; não há dados próprios de usuários ou de produto neste texto. Os estudos citados medem situações específicas, e os resultados podem mudar com novas ferramentas e contextos.
