# Configuração do latexmk (também usada pelo Overleaf)
$pdf_mode = 1;                       # compila com pdflatex
$out_dir  = 'build';                 # arquivos auxiliares e PDF ficam em build/
ensure_path('TEXINPUTS', './estilo//');  # classe, tema e paletas ficam em estilo/
