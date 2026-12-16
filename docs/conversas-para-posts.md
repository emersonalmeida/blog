# Conversas com IA → posts

Este fluxo serve para ChatGPT, Codex, Orca IDE e outras ferramentas. O agente pode
executá-lo quando Emerson pedir para registrar uma conversa ou atividade no blog.
O post publica o aprendizado e as evidências, não uma transcrição bruta.

## Entrada

Use a conversa fornecida na sessão, um arquivo indicado pelo usuário ou um resumo
com links para os artefatos. Não vasculhe históricos privados de outras ferramentas.
Se faltar acesso à conversa, peça o trecho ou o caminho. Não copie prompts privados,
dados pessoais, credenciais nem conteúdo de terceiros sem autorização.

Anote, quando disponíveis: ferramenta e agente, período, pergunta inicial, ações,
arquivos ou commits relevantes, comandos e resultados de testes, fontes consultadas,
decisões humanas e estado atual. Links para repositórios e documentação pública
facilitam a conferência; caminhos locais servem apenas como referência de trabalho.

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
