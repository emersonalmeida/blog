# Conversas com IA → posts

Este fluxo serve para ChatGPT, Codex, Grok, Claude, Gemini, Orca IDE e qualquer
outra ferramenta de IA. O agente pode executá-lo quando Emerson pedir para
registrar uma conversa, pesquisa ou atividade no blog, ou encomendar diretamente
uma pesquisa e seu artigo.
O post publica o aprendizado e as evidências, não uma transcrição bruta.

Toda pesquisa disponibilizada pode alimentar o blog. Isso não exige um post por
chat: assuntos relacionados podem atualizar um artigo; uma investigação extensa
pode produzir uma série. Registre o destino do material para não perder pautas
nem publicar o mesmo conteúdo várias vezes.

## Duas entradas, o mesmo resultado verificável

- **Chat existente:** extraia pergunta, fontes, ações, descobertas e limites.
  Respostas anteriores são pistas a conferir. Aproveite a pesquisa já feita e
  complete as lacunas, sem começar do zero nem transformar repetição em prova.
- **Pesquisa encomendada:** formule a pergunta, selecione fontes pertinentes,
  registre evidências e só então consolide a tese e o artigo. A hipótese inicial
  pode mudar quando surgirem dados contrários.

Nos dois casos, produza um artigo compreensível sem acesso ao chat. Para trabalhos
extensos, guarde em `docs/` um dossiê com consultas realizadas, fontes lidas, matriz
de afirmações e evidências, divergências e limites de acesso. Quantidade de links
não substitui qualidade ou independência; duas páginas sobre o mesmo estudo não
são dois experimentos. Em história, acervos, artefatos, datações e documentos são
dados: não invente métricas de demanda ou popularidade para parecer quantitativo.

Registre ao menos: pesquisa/conversa, ferramenta, data, pergunta, caminho do dossiê,
post associado e estado (`pesquisa`, `rascunho`, `revisão` ou `publicado`). A existência
de um commit não comprova revisão humana nem publicação no site. Este procedimento
não importa automaticamente conversas de outras plataformas.

## Entrada

Use a conversa fornecida na sessão, um arquivo indicado pelo usuário ou um resumo
com links para os artefatos. Não vasculhe históricos privados de outras ferramentas.
Se faltar acesso à conversa, peça o trecho ou o caminho. Não copie prompts privados,
dados pessoais, credenciais nem conteúdo de terceiros sem autorização.

Anote, quando disponíveis: ferramenta e agente, período, pergunta inicial, ações,
arquivos ou commits relevantes, comandos e resultados de testes, fontes consultadas,
decisões humanas e estado atual. Links para repositórios e documentação pública
facilitam a conferência; caminhos locais servem apenas como referência de trabalho.

Marque o nível de acesso de cada fonte: texto integral, resumo, trecho indexado ou
acesso bloqueado. Não descreva como lido um artigo cujo acesso ficou restrito ao
comunicado de imprensa. Separe fontes consultadas das apenas sugeridas.

## Produção

1. Encontre a tese: o que o trabalho ensinou e para quem isso é útil? Escolha um
   escopo pequeno. Se a conversa cobrir vários assuntos, proponha uma série.
2. Confira fatos externos em fontes citáveis. Trate respostas de IA como hipóteses
   até confirmá-las. Para código e testes, confira o estado real dos arquivos e os
   resultados disponíveis; não diga que algo foi testado sem evidência.
3. Escolha entre atualizar um post existente ou criar `_posts/AAAA-MM-DD-slug.md`.
   Evite repetir assunto e permalink. Preencha o front matter exigido em `AGENTS.md`.
4. Escreva em pt-BR, com tese explícita, método, evidências, resultado e limites.
   Diga qual parte foi observada, qual foi inferida e o que ainda falta fazer.
   Identifique a colaboração da IA com precisão em `author` ou no corpo.
5. Revise links, data, afirmações, privacidade e o diff. Rode `./scripts/check.sh`
   ou `bundle exec jekyll build` antes do commit.
6. Faça commit local apenas dos caminhos relacionados, com mensagem em pt-BR.
   Para um post isolado, `./scripts/commit-post.sh _posts/AAAA-MM-DD-slug.md`
   valida o build e adiciona somente esse arquivo. Informe o hash e o que falta
   revisar. Emerson faz o push manualmente.

## Estrutura sugerida

- Abertura com a pergunta e a tese.
- Contexto e escopo da conversa.
- O que foi feito, com links para fontes e artefatos.
- O que a evidência mostrou, incluindo testes e falhas relevantes.
- Limites, dúvidas e próximos passos.

O corpo começa em texto ou `##`; o layout já cria o H1. Não use a data da conversa
como data de publicação automaticamente: confirme a cronologia no texto.

## Teste registrado

O [experimento sobre a origem do design, de 16/12/2026](../../obsidian/projetos/blog/blog-pesquisa-experimento-pesquisa-com-ia-que-vira-post.md)
registra uma pesquisa encomendada a um subagente, a revisão pelo agente principal
e os limites da comparação com textos derivados de trabalho anterior. Use os
critérios do teste para avaliar novos artigos; não trate uma única rodada como
prova de que um dos caminhos é sempre melhor.
