# Registro da sessão: pesquisa com IA e conteúdo do blog

Data: 16/12/2026. Direção: Emerson. Execução: Codex, com um subagente no experimento de pesquisa. Escopo: revisão do repositório, inventário editorial e teste de pesquisa que vira artigo.

## Objetivo definido por Emerson

Transformar pesquisas e conversas de trabalho com qualquer IA — ChatGPT, Codex, Grok e outras — em conteúdo útil, rico e verificável. O leitor deve conseguir aprender com a investigação de Emerson e do agente, consultar as evidências ou pedir a outro agente que leia, resuma e analise o artigo.

O chat é matéria-prima. Cada pesquisa disponibilizada pode gerar pauta, artigo, série ou atualização de conteúdo existente. Publicação exige elaboração editorial, fontes verificadas e limites declarados. O pedido para documentar e commitar esta sessão não equivale à aprovação humana das interpretações históricas nem autoriza push.

## Revisão do repositório e do planejamento

- O histórico até `9883c7a` reunia 14 posts: dois sobre design, 11 da série Anatomia das Fontes e um sobre produtividade com IA. Os autores dos commits apareciam como `ea <ea@pc>`; isso não permite atribuir cada alteração a uma ferramenta específica.
- A consulta pública da referência remota confirmou `9883c7a` na `main` naquele momento. O acesso SSH falhou; a conferência por HTTPS funcionou. Não houve push nesta sessão.
- No Linear, os 11 cards da série (EME-265 a EME-275) estavam em Done. O antigo backlog de conteúdo EME-247 estava em Canceled. Não foi encontrada uma fila ativa de próximas publicações no projeto blog consultado.
- O rascunho de 30 dias com IA foi substituído pelo artigo de evidências, não é uma próxima publicação agendada. Os exemplos “Meu Primeiro/Segundo/Terceiro Post” no Obsidian são placeholders.
- O relatório antigo do lab ainda descrevia dois posts e sugeria produzir o terceiro. Esse estado foi superado pelo conteúdo do repositório.

## Diagnóstico operacional

O procedimento [Conversas com IA → posts](conversas-para-posts.md) já existia e estava ligado ao README e ao AGENTS.md. O acionamento dependia de pedido explícito e de acesso fornecido à conversa. Não foi encontrada no repositório integração que capture chats de diferentes plataformas, inventário geral conversa–post ou alimentação automática da fila editorial.

O script `commit-post.sh` foi exercitado em um repositório temporário: fez build, executou checagens e criou commit somente do post indicado. Esse teste confirma a etapa técnica de um artigo já escrito; não cria pesquisa nem importa conversas.

## Experimento realizado

Emerson pediu explicitamente um subagente para pesquisar “a origem do design” e produzir um post. O subagente reuniu fontes e escreveu a primeira versão. O agente principal conferiu parte das fontes, acrescentou o caso de Blombos, revisou o texto e validou o site.

Entregas no commit `ff62f5c`:

- [Artigo sobre a origem do design](../_posts/2026-12-16-origem-do-design-evidencias.md), com aproximadamente 2.357 palavras e 14 URLs externas distintas.
- [Dossiê de pesquisa](pesquisa-origem-design-2026-12-16.md), com 20 unidades documentais, matriz de evidências, consultas, acesso e lacunas. Há 13 registros com corpo textual recuperado e sete parciais; não são 20 estudos independentes.
- [Relatório do experimento](experimento-pesquisa-para-post-2026-12-16.md), com critérios, resultados e limites da comparação.
- Notas editoriais nos dois artigos antigos, encaminhando à pesquisa revisada e identificando afirmações não demonstradas.
- Ampliação do procedimento para as duas entradas: chat existente e pesquisa encomendada, com registro de fontes, destino editorial e nível de acesso.

O novo texto separa fabricação material, reflexão sobre o projeto e institucionalização. A evidência orientou a tese; frases fortes como “UX nasceu na caverna” deixaram de ser tratadas como descobertas históricas demonstradas.

## Validação e limitações

O build e `./scripts/check.sh` passaram em cópias temporárias. Na versão com o novo artigo, foram verificadas 21 páginas HTML, sem destinos locais inexistentes; o artigo foi gerado com um H1, incluído no feed e no sitemap, sem Liquid cru. A pasta docs permaneceu excluída. O `_site/` do checkout original não foi alterado.

Pendências técnicas identificadas e ainda não corrigidas nesta sessão:

1. Paginação ignorada: o plugin exige `index.html`, enquanto o repositório usa `index.md`; o layout atual também lista diretamente todos os posts.
2. Modo escuro incompleto: cores escuras de navegação e tabelas herdadas do Minima não são inteiramente ajustadas pelo CSS novo.
3. Verificação de categorias/tags pode aprovar arquivos ausentes; o script não verifica links internos apesar da descrição no README. A checagem de links desta sessão foi complementar.
4. O build em Docker emite avisos de depreciação Sass. A imagem usa Jekyll 4 e não reproduz exatamente o ambiente oficial do GitHub Pages.

## Decisão e próximos passos

Aceitar as duas entradas e exigir o mesmo resultado verificável: pergunta, evidências, descobertas, artigo, revisão e validação. O experimento demonstrou a execução da pesquisa direta e sua rastreabilidade; não demonstrou superioridade sobre reaproveitar chats. Não houve teste cego com leitores nem comparação controlada de custo e tempo.

Próximos passos registrados, sem criação de novas automações ou cards:

- Emerson revisar o artigo e avaliar o que aprendeu, quais afirmações consegue conferir e quais passagens precisam de esclarecimento.
- Executar uma comparação com chats fornecidos pelo usuário, critérios equivalentes e medição do esforço total, incluindo pesquisa anterior e revisão.
- Consolidar uma fila editorial de pesquisas disponibilizadas e seus posts correspondentes; o procedimento atual define os campos, mas ainda não existe integração entre ferramentas.
- Corrigir as pendências técnicas em alterações próprias.
- Publicar apenas após revisão e autorização explícita para push, ou push manual de Emerson.

Estado ao encerrar: conteúdo e documentação em commits locais revisáveis. A revisão humana do artigo continua pendente. Nenhum histórico privado de ferramenta foi importado e nenhuma mensagem foi enviada a terceiros.
