# Esquenta Matemático — apostila (Pet‑AME / UNESPAR)

Apostila em LaTeX do minicurso **Esquenta Matemático**, que revisa os conteúdos do ensino
fundamental e médio usados em Cálculo I. O conteúdo e as regras de escrita estão em
[PLANEJAMENTO.md](PLANEJAMENTO.md).

## Estrutura da pasta

```
apostila.tex          arquivo principal: dados da capa e lista de capítulos
PLANEJAMENTO.md       planejamento de conteúdo e regras dos exercícios
Makefile              comandos de compilação
.latexmkrc            configuração do latexmk (também vale no Overleaf)
capitulos/            um arquivo .tex por capítulo (01-numeros-reais.tex, ...)
estilo/
  esquenta.cls        classe com todo o visual (capa, títulos, caixas, gabarito)
  tema.tex            paleta de cores em uso (paleta institucional)
  temas/              paletas alternativas para comparação
figuras/              imagens usadas nos capítulos (crie quando precisar)
build/                arquivos auxiliares da compilação (gerado, não versionado)
pdf/                  PDFs finais (gerado, não versionado)
  apostila.pdf
  paletas/            uma versão da apostila por paleta de estilo/temas/
```

## Como compilar

É preciso ter uma distribuição TeX (TeX Live) com `latexmk`.

```bash
make
```

| Comando | O que faz |
|---|---|
| `make` | gera `pdf/apostila.pdf` |
| `make paletas` | gera uma versão por paleta em `pdf/paletas/` |
| `make paleta-floresta` | gera só a paleta `estilo/temas/floresta.tex` |
| `make limpar` | apaga `build/` |

Sem `make`, o equivalente é `latexmk -pdf apostila.tex` (o PDF fica em `build/`).

## Como escrever

- **Novo capítulo:** crie `capitulos/NN-nome.tex` e acrescente `\input{capitulos/NN-nome}`
  em `apostila.tex`, antes de `\backmatter`.
- **Exercícios:** vêm do banco de questões; a fonte vai entre colchetes e a resposta depois
  de `\tcblower` (ela é levada para o Gabarito automaticamente):

  ```latex
  \begin{exercicio}[Enem 2023]
    Enunciado...
  \tcblower
    (C) Resolução curta.
  \end{exercicio}
  ```
- **Caixas disponíveis:** `definicao`, `teorema`, `propriedade`, `exemplo` + `resolucao`,
  `motivacao`, `nocalculo`, `erroscomuns` + `\erro{errado}{certo}`, `dica`, `atencao`,
  `curiosidade`, `nota`, `objetivos`, `resumo`. Detalhes no cabeçalho de `estilo/esquenta.cls`.
- **Cores:** edite `estilo/tema.tex`. Para testar uma paleta nova, crie
  `estilo/temas/minhapaleta.tex` e rode `make paleta-minhapaleta`.
- **Versão sem respostas:** use `\documentclass[semgabarito]{esquenta}` em `apostila.tex`.
