# Experimento: pesquisa com IA que vira post

Data: 16/12/2026. Responsáveis: Emerson (pergunta e direção), Codex (pesquisa, redação e revisão por agentes). Revisão editorial humana: pendente.

## Pergunta e desenho do teste

Emerson quer transformar pesquisas e conversas com qualquer IA em conteúdo que poupe trabalho ao leitor: evidências acessíveis, descobertas explicadas, método e limites. Nesta sessão, pediu explicitamente um subagente para pesquisar **a origem do design** e criar um artigo.

Comparamos duas possibilidades de entrada:

1. **Conversa existente → pesquisa editorial → post.** Reaproveitar perguntas, fontes e descobertas de um chat, verificando as alegações antes da escrita pública.
2. **Encomenda de pesquisa → pesquisa editorial → post.** Pedir ao agente que investigue a pergunta, registre as evidências e produza o artigo na mesma tarefa.

O ensaio executa a segunda possibilidade. Os dois posts de 03/12 e o registro local do processo anterior servem como referência histórica. Não constituem um braço experimental equivalente: têm instruções, datas, acesso a fontes e revisão diferentes. Não há comparação controlada de tempo, custo ou compreensão do leitor. Não atribuiremos uma nota arbitrária nem um vencedor universal.

## Critérios definidos para esta rodada

| Critério | Evidência exigida |
|---|---|
| Rastreabilidade | Afirmações centrais ligadas a URLs específicas e registro do que foi lido |
| Qualidade das fontes | Estudos originais, documentos históricos e acervos identificáveis; distinguir interpretação institucional de fonte primária |
| Diversidade pertinente | Tipos de evidência e contextos diferentes, sem contar republicações como confirmações independentes |
| Descoberta | Explicar o que a evidência muda na resposta à pergunta, sem vender interpretação como fato novo |
| Controle de erros | Conferir datas, unidades, alcance dos resultados e alegações herdadas dos textos antigos |
| Utilidade | Leitor consegue explicar a resposta, entender pelo menos um mecanismo e localizar a evidência |
| Reutilização | Dossiê estruturado permite que pessoas e agentes reconstruam as afirmações sem acesso ao chat original |
| Transparência | Bloqueios, leitura parcial, lacunas, autoria e revisão humana pendente declarados |
| Publicação técnica | Front matter, permalink único, um H1, links locais, build e ausência de documentação interna no site |

Quantidade de fontes é um inventário, não uma medida automática de rigor. Dados históricos incluem artefatos, datações, registros de acervo e documentos; não precisam virar estatísticas artificiais. Trends, stars, views e opiniões de comunidades não respondem, por si, à origem histórica do design.

## Execução observada

- O agente principal leu as instruções, o procedimento editorial e os dois artigos anteriores.
- Um subagente recebeu a pesquisa e a produção de dois artefatos: dossiê de fontes e artigo. O agente principal faz revisão separada das afirmações e validação técnica. São agentes da mesma família; isso não equivale a parecer independente de historiador ou arqueólogo.
- Foram utilizados busca e leitura web. Não foram acionadas APIs de Unidata, bases pagas ou coletores de redes sociais. Não houve varredura de históricos privados de ChatGPT, Grok ou outras ferramentas.
- A versão anterior intitulada “refinamento v3.0” contém zero URLs externas no corpo e referências. A primeira versão também contém zero URLs externas, embora nomeie instituições e publicações. Isso dificulta auditar as alegações; a contagem não prova que nenhuma pesquisa tenha ocorrido.
- A revisão identificou problemas concretos a investigar: Lascaux datada de 40.000 a.C.; função das pinturas afirmada como instrução de caça; origem do UX situada na caverna; imprensa apresentada como primeira reprodução em escala; Bauhaus reduzida a um objetivo único.

## Artefatos

- [Dossiê da pesquisa](pesquisa-origem-design-2026-12-16.md).
- [Novo artigo](../_posts/2026-12-16-origem-do-design-evidencias.md).
- Posts históricos: [versão inicial](../_posts/2026-12-03-origem-e-timeline-do-design.md) e [refinamento v3.0](../_posts/2026-12-03-origem-e-timeline-do-design-refinamento-v3.md).

## Resultado da rodada

Estado editorial: **revisão humana pendente; artigo preparado em commit local, sem push**. O registro não implica que Emerson tenha aprovado as interpretações históricas.

| Item | Resultado observado |
|---|---|
| Entrada | Encomenda direta de pesquisa e artigo sobre a origem do design |
| Produção | Um subagente pesquisou e redigiu; o agente principal conferiu fontes, ampliou um caso e revisou o texto |
| Dossiê | 20 unidades documentais; 13 com corpo textual recuperado e 7 parciais; estudos e suas divulgações identificados como relacionados |
| Artigo | Aproximadamente 2.357 palavras, 14 URLs externas distintas e permalink próprio |
| Descoberta central | Fabricação, concepção e institucionalização exigem fontes diferentes; uma data única apaga essa distinção |
| Dado novo em relação ao material anterior | Estudo de 2026 relata estêncil de mão com mínimo de 67.800 anos; a notícia foi rastreada até metadados do artigo e comunicado editorial, com acesso parcial ao estudo declarado |
| Exemplo de método explicado | Blombos: reprodução experimental e comparação de traços ajudam a investigar técnica; a função simbólica permanece discutida |
| Revisão do legado | Notas nos dois posts antigos apontam limitações e encaminham à nova pesquisa; os corpos históricos foram preservados |
| Verificação técnica | `./scripts/check.sh` passou em cópia temporária; 21 páginas sem links locais inexistentes; novo post com um H1, presente no feed/sitemap, sem Liquid cru; `docs/` excluído do site |
| Avisos do build | Paginação ignorada e avisos de depreciação Sass já existentes; não impedem o artigo de ser gerado |
| Tempo e custo | Não instrumentados para comparação; sem alegação de economia percentual |
| Utilidade para leitores | Ainda não testada com leitores externos ou avaliação cega |

O ganho verificável sobre os textos anteriores é a **rastreabilidade**: cada núcleo factual do novo artigo tem referência direta, e as interpretações são delimitadas. Não se conclui daí que as fontes sejam infalíveis, que todo o acesso seja reproduzível ou que o texto já tenha demonstrado valor para o público.

O teste também expôs um risco do método antigo: exigir uma tese forte e uma descoberta surpreendente pode favorecer analogias indevidas. Nesta rodada, o enquadramento foi ajustado à evidência, sem converter “a caverna é uma interface” em resultado arqueológico.

**Decisão de processo:** aceitar as duas entradas e exigir o mesmo dossiê verificável. Reaproveitar chats quando já contêm pesquisa útil; encomendar pesquisa nova quando faltam evidências ou uma pergunta foi apenas esboçada. A recomendação deriva da auditabilidade observada, não de uma vitória experimental de um caminho sobre o outro.

Registro mínimo desta pesquisa: ferramenta Codex; data 16/12/2026; pergunta “a origem do design”; dossiê e post ligados acima; estado `revisão`; publicação depende da revisão de Emerson e do push manual.

## Como comparar de verdade as duas entradas

Em uma rodada posterior, usar duas perguntas de dificuldade semelhante e alternar a entrada. Disponibilizar aos dois caminhos o mesmo conjunto de evidências verificadas, a mesma extensão e os mesmos critérios editoriais. No caminho de reaproveitamento, fornecer um chat exportado pelo usuário; no outro, a pergunta e o briefing. Registrar tempo total, incluindo trabalho anterior de pesquisa do chat, leitura, revisão e correções — não apenas o tempo de gerar texto.

Entregar os textos sem identificar o caminho a leitores que não participaram da criação. Perguntar o que aprenderam, quais alegações conseguem localizar nas fontes e quais pontos continuam confusos. Registrar erros factuais, retrabalho e entendimento; uma preferência por estilo não mede rigor histórico. Uma rodada com um único tema continua insuficiente para generalizar.

## Fluxo reutilizável em qualquer ferramenta

O chat é uma entrada possível, e a encomenda direta é outra. Ambos precisam produzir os mesmos artefatos: **pergunta → evidências → descobertas e limites → artigo → revisão → validação**.

Para cada pesquisa disponibilizada, registrar ferramenta, pergunta, data, fontes e artefatos, post relacionado e estado editorial. Uma conversa pode produzir uma pauta, vários artigos ou atualização de um texto existente. Sem evidência suficiente, o resultado fica como pesquisa ou rascunho. Este teste não instala captura automática nem cria acesso a conversas de outras plataformas. O push continua manual.
