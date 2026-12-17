# Revisão técnica — 17/12/2026

Concluídas as três pendências técnicas do registro de 16/12: home em
`index.html` e layout que usa `paginator.posts`; cores de navegação e linhas
alternadas de tabelas no modo escuro; validação que exige categorias/tags,
aceita páginas sem H1 e rejeita links/imagens locais ausentes.

Verificação em cópia temporária com a imagem existente `ea/blog-dev`:
`./scripts/check.sh` passou; build com `paginate: 2` gerou a segunda página
e limitou a home a dois posts; link inexistente inserido apenas na cópia foi
rejeitado. O `_site/` original foi preservado. As cores tiveram revisão de
CSS, sem inspeção visual de navegador. Permanecem avisos Sass e a diferença
entre Jekyll local e GitHub Pages; revisão editorial e push seguem humanos.
