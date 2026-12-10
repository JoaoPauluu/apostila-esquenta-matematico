# Esquenta Matemático — comandos de compilação
#   make            gera pdf/apostila.pdf
#   make paletas    gera uma versão por paleta de estilo/temas/ em pdf/paletas/
#   make paleta-X   gera só a paleta X (ex.: make paleta-floresta)
#   make limpar     apaga os arquivos auxiliares (build/)

PALETAS := $(basename $(notdir $(wildcard estilo/temas/*.tex)))

.PHONY: all apostila paletas limpar

all: apostila

apostila:
	latexmk -pdf -interaction=nonstopmode apostila.tex
	@mkdir -p pdf && cp build/apostila.pdf pdf/apostila.pdf

paletas: $(addprefix paleta-,$(PALETAS))

paleta-%:
	latexmk -pdf -interaction=nonstopmode -jobname=apostila-$* -usepretex='\def\esqtema{temas/$*}' apostila.tex
	@mkdir -p pdf/paletas && cp build/apostila-$*.pdf pdf/paletas/apostila-$*.pdf

limpar:
	rm -rf build
