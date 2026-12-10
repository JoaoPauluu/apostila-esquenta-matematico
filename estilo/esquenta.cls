%% =====================================================================
%%  esquenta.cls — Classe para apostilas do minicurso "Esquenta Matemático"
%% ---------------------------------------------------------------------
%%  Compilar com:  latexmk -pdf apostila.tex   (ou pdflatex 2x)
%%
%%  Opções da classe:
%%    semgabarito -> \gabarito não imprime as respostas (versão sem respostas)
%%  Cores: edite estilo/tema.tex para mudar a paleta (exemplos em estilo/temas/).
%%
%%  Ambientes disponíveis:
%%    definicao, teorema, propriedade, proposicao, corolario, lema   [título opcional]
%%    exemplo [título opcional] + resolucao
%%    exercicio [fonte] ... \tcblower resposta   (respostas vão para \gabarito)
%%    motivacao, nocalculo, erroscomuns (+ \erro{errado}{certo})
%%    dica, atencao, curiosidade, nota        (caixas com ícone)
%%    objetivos, resumo
%%    alternativas / alternativas*            (múltipla escolha; * = em linha)
%%  Comandos:
%%    itens(n) -> itens em n colunas (\task); use no lugar de multicols nas caixas
%%    \formula{...}   fórmula destacada      \linhas{n}  linhas para resposta
%%    \capa  \contracapa  \secaoextra{Título}  (capítulo sem número)
%% =====================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{esquenta}[2026/12/10 Template de apostila de matematica]

\newif\ifsemgabarito
\semgabaritofalse
\DeclareOption{semgabarito}{\semgabaritotrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{book}}
\ProcessOptions\relax
\LoadClass[a4paper,11pt,oneside,openany]{book}

%% ---------------------------------------------------------------------
%%  Idioma e fontes
%% ---------------------------------------------------------------------
\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage[brazil]{babel}
\RequirePackage{amsmath,amssymb,mathtools}
\RequirePackage{amsthm}
\RequirePackage{needspace}
% Funções trigonométricas inversas (notação brasileira)
\DeclareMathOperator{\arcsen}{arc\,sen}
\DeclareMathOperator{\arctg}{arc\,tg}
\RequirePackage{newpxtext}            % texto: Palatino moderno
\RequirePackage[varbb]{newpxmath}     % matemática combinando
\RequirePackage[semibold]{sourcesanspro} % títulos: Source Sans Pro
\RequirePackage{fontawesome5}
\RequirePackage[protrusion=true,expansion=true]{microtype}
\RequirePackage{setspace}
\setstretch{1.12}

%% ---------------------------------------------------------------------
%%  Paleta de cores (troque aqui para mudar a identidade visual)
%% ---------------------------------------------------------------------
\RequirePackage[table]{xcolor}
% O arquivo estilo/tema.tex (opcional) pode redefinir qualquer
% cor abaixo. Cores que ele não definir ficam com o valor padrão.
% Outro arquivo de tema pode ser escolhido na compilação, ex.:
%   make paleta-floresta   (usa estilo/temas/floresta.tex)
\ifdefined\esqtema\InputIfFileExists{\esqtema.tex}{}{}\else\InputIfFileExists{tema.tex}{}{}\fi
\newcommand{\esq@cor}[3]{\@ifundefinedcolor{#1}{\definecolor{#1}{#2}{#3}}{}}
\newcommand{\esq@corlet}[2]{\@ifundefinedcolor{#1}{\colorlet{#1}{#2}}{}}
% Paleta base
\esq@cor{primaria}{HTML}{1F2A6B}   % azul-índigo
\esq@cor{secundaria}{HTML}{0FA3B1} % turquesa
\esq@cor{destaque}{HTML}{FF6B4A}   % coral
\esq@cor{ouro}{HTML}{F2A922}       % amarelo
\esq@cor{verde}{HTML}{2BB673}
\esq@cor{tinta}{HTML}{262A3B}      % cor do texto
\esq@cor{cinza}{HTML}{8A90A3}
\esq@cor{cinzaclaro}{HTML}{F2F4F8}
% Cores por elemento (derivadas da paleta base)
\esq@corlet{corCapitulo}{secundaria}
\esq@corlet{corRotulo}{destaque}        % "CAPÍTULO 1" acima do título
\esq@corlet{corDefinicao}{primaria}
\esq@corlet{corTeorema}{secundaria!85!black}
\esq@corlet{corExemplo}{destaque}
\esq@corlet{corExercicio}{destaque}
\esq@corlet{corDica}{ouro}
\esq@corlet{corAtencao}{destaque}
\esq@corlet{corErro}{destaque}
\esq@corlet{corCuriosidade}{secundaria}
\esq@corlet{corNota}{primaria}
\esq@corlet{corMotivacao}{verde}
\esq@corlet{corCalculo}{primaria}
\esq@corlet{corResumo}{secundaria}
\esq@corlet{corCerto}{verde!80!black}

%% ---------------------------------------------------------------------
%%  Layout da página
%% ---------------------------------------------------------------------
\RequirePackage[a4paper,top=2.6cm,bottom=2.6cm,left=2.4cm,right=2.4cm,
  headheight=16pt,headsep=22pt,footskip=36pt]{geometry}
\RequirePackage{graphicx}
\graphicspath{{figuras/}}  % imagens das questões e figuras ficam em figuras/
\RequirePackage{booktabs,array,tabularx}
\RequirePackage{multicol}
\RequirePackage{calc}
\RequirePackage{xparse}
\setlength{\parindent}{0pt}
\setlength{\parskip}{6pt plus 2pt}

%% ---------------------------------------------------------------------
%%  TikZ / PGFPlots
%% ---------------------------------------------------------------------
\RequirePackage{tikz}
\usetikzlibrary{calc,positioning,arrows.meta,patterns,decorations.pathmorphing}
\RequirePackage{pgfplots}
\pgfplotsset{compat=1.18}
\pgfplotsset{
  esquenta/.style={
    axis lines=middle,
    axis line style={-{Stealth[length=6pt]}, tinta, line width=0.8pt},
    grid=major, grid style={cinza!20},
    tick label style={font=\sffamily\footnotesize, text=tinta},
    label style={font=\sffamily\small},
    xlabel={$x$}, ylabel={$y$},
    xlabel style={anchor=west}, ylabel style={anchor=south},
    every axis plot/.append style={line width=1.6pt, smooth, samples=120},
    cycle list={{secundaria},{destaque},{primaria},{ouro}},
    width=0.75\linewidth, height=6.2cm,
  },
}

%% ---------------------------------------------------------------------
%%  Metadados da apostila
%% ---------------------------------------------------------------------
\newcommand{\@curso}{Minicurso de Matemática}
\newcommand{\@subtitulo}{}
\newcommand{\@instituicao}{}
\newcommand{\@edicao}{}
\newcommand{\@contato}{}
\newcommand{\curso}[1]{\renewcommand{\@curso}{#1}}
\newcommand{\subtitulo}[1]{\renewcommand{\@subtitulo}{#1}}
\newcommand{\instituicao}[1]{\renewcommand{\@instituicao}{#1}}
\newcommand{\edicao}[1]{\renewcommand{\@edicao}{#1}}
\newcommand{\contato}[1]{\renewcommand{\@contato}{#1}}

%% ---------------------------------------------------------------------
%%  Capa
%% ---------------------------------------------------------------------
\newcommand{\capa}{%
  \begin{titlepage}
  \renewcommand{\thepage}{capa}%
  \thispagestyle{empty}
  \begin{tikzpicture}[remember picture,overlay]
    \fill[primaria] (current page.south west) rectangle (current page.north east);
    \begin{scope}
      \clip (current page.south west) rectangle (current page.north east);
      % malha quadriculada
      \draw[white,opacity=0.05,step=1cm] (current page.south west) grid (current page.north east);
      % formas geométricas
      \fill[secundaria] ($(current page.north east)+(-2.5,-4.5)$) circle (5.6cm);
      \draw[white,opacity=0.25,line width=1pt] ($(current page.north east)+(-2.5,-4.5)$) circle (7.2cm);
      \draw[white,opacity=0.12,line width=1pt] ($(current page.north east)+(-2.5,-4.5)$) circle (8.6cm);
      \fill[destaque] ($(current page.north east)+(-8.6,-9.1)$) circle (1.9cm);
      \fill[ouro]     ($(current page.north east)+(-3.4,-11.6)$) circle (0.6cm);
      \fill[white,opacity=0.9] ($(current page.north east)+(-9.9,-3.2)$) circle (0.18cm);
      % símbolos matemáticos ao fundo
      \node[white,opacity=0.18,font=\fontsize{70}{70}\selectfont,rotate=-12]
        at ($(current page.north west)+(3.2,-3.4)$) {$\displaystyle\int$};
      \node[white,opacity=0.14,font=\fontsize{48}{48}\selectfont,rotate=10]
        at ($(current page.north west)+(7.0,-6.0)$) {$\pi$};
      \node[white,opacity=0.85,font=\fontsize{40}{40}\selectfont]
        at ($(current page.north east)+(-2.9,-4.3)$) {$\displaystyle\sum_{n=1}^{\infty}$};
      \node[white,opacity=0.12,font=\fontsize{40}{40}\selectfont,rotate=-6]
        at ($(current page.south east)+(-3.2,4.6)$) {$\sqrt{x}$};
      % gráfico de uma função ao fundo
      \begin{scope}[shift={($(current page.south west)+(0,5.4)$)}]
        \draw[secundaria,opacity=0.9,line width=2pt,domain=0:21.5,samples=200,smooth]
          plot (\x,{0.9*sin(0.75*\x r)});
        \draw[white,opacity=0.35,line width=1.2pt,domain=0:21.5,samples=200,smooth]
          plot (\x,{0.9*cos(0.75*\x r)-0.3});
        \draw[white,opacity=0.25,line width=0.6pt] (0,0) -- (21.5,0);
      \end{scope}
    \end{scope}

    % selo do minicurso
    \node[anchor=west,fill=destaque,text=white,rounded corners=11pt,
          inner xsep=12pt,inner ysep=6pt,font=\sffamily\bfseries\small]
      at ($(current page.west)+(2.2,3.6)$) {\MakeUppercase{\@curso}};
    % título
    \node[anchor=north west,text=white,text width=15cm,align=left,
          font=\sffamily\bfseries\fontsize{46}{50}\selectfont]
      (titulo) at ($(current page.west)+(2.1,2.9)$) {\@title};
    % subtítulo
    \node[anchor=north west,text=white,text width=14cm,align=left,opacity=0.85,
          font=\sffamily\Large] (sub) at ($(titulo.south west)+(0.05,-0.25)$) {\begin{hyphenrules}{nohyphenation}\@subtitulo\end{hyphenrules}};
    \draw[ouro,line width=3pt] ($(sub.south west)+(0.15,-0.4)$) -- ++(2.4,0);

    % rodapé da capa
    \node[anchor=south west,text=white,align=left,font=\sffamily\large]
      at ($(current page.south west)+(2.2,1.9)$)
      {\textbf{\@author}\\[2pt]{\normalsize\color{white!80}\@instituicao}};
    \node[anchor=south east,text=white,align=right,font=\sffamily\normalsize]
      at ($(current page.south east)+(-2.2,1.9)$)
      {\@edicao\\[2pt]\@date};
  \end{tikzpicture}
  \end{titlepage}
  \setcounter{page}{1}%
}

%% ---------------------------------------------------------------------
%%  Contracapa
%% ---------------------------------------------------------------------
\newcommand{\contracapa}{%
  \clearpage\thispagestyle{empty}\null
  \begin{tikzpicture}[remember picture,overlay]
    \fill[primaria] (current page.south west) rectangle (current page.north east);
    \begin{scope}
      \clip (current page.south west) rectangle (current page.north east);
      \draw[white,opacity=0.05,step=1cm] (current page.south west) grid (current page.north east);
      \fill[secundaria] ($(current page.south west)+(2,3)$) circle (4.5cm);
      \fill[destaque]   ($(current page.south west)+(7.2,1.4)$) circle (1.1cm);
    \end{scope}
    \node[text=white,align=center,font=\sffamily\bfseries\huge]
      at ($(current page.center)+(0,2)$) {\@curso};
    \node[text=white,align=center,font=\sffamily\large,opacity=0.85,text width=12cm]
      at ($(current page.center)+(0,0.6)$) {\@instituicao};
    \node[text=white,align=center,font=\sffamily\normalsize,text width=12cm]
      at ($(current page.center)+(0,-1)$) {\@contato};
  \end{tikzpicture}
}

%% ---------------------------------------------------------------------
%%  Títulos (capítulos e seções)
%% ---------------------------------------------------------------------
\RequirePackage[explicit]{titlesec}
\newlength{\esq@largtitulo}

\newcommand{\esq@faixa}{%
  \begin{tikzpicture}[remember picture,overlay]
    \fill[primaria] (current page.north west) rectangle ([yshift=-0.55cm]current page.north east);
    \fill[secundaria] ([yshift=-0.55cm]current page.north west) rectangle ([yshift=-0.7cm,xshift=7cm]current page.north west);
    \fill[destaque] ([yshift=-0.55cm,xshift=7cm]current page.north west) rectangle ([yshift=-0.7cm,xshift=9cm]current page.north west);
  \end{tikzpicture}}

\titleformat{\chapter}[block]{\esq@faixa}{}{0pt}{%
  \setlength{\esq@largtitulo}{\linewidth-3.2cm}%
  \begin{tikzpicture}
    \node[anchor=north west,fill=corCapitulo,rounded corners=10pt,
          minimum width=2.4cm,minimum height=2.4cm,text=white,
          font=\sffamily\bfseries\fontsize{54}{54}\selectfont] (n) at (0,0) {\thechapter};
    \node[anchor=north west,text=corRotulo,font=\sffamily\bfseries\small]
      (l) at ($(n.north east)+(0.55,-0.05)$) {\MakeUppercase{\chaptername}\ \thechapter};
    \node[anchor=north west,text width=\esq@largtitulo,align=left,inner xsep=0pt,
          text=primaria,font=\sffamily\bfseries\fontsize{28}{32}\selectfont]
      (t) at ($(l.south west)+(0.333em,-0.05)$) {#1};
    \draw[cinza!30,line width=0.8pt] ($(n.south west)+(0,-0.45)$) -- ++(\linewidth-1pt,0);
  \end{tikzpicture}}
\titleformat{name=\chapter,numberless}[block]{\esq@faixa}{}{0pt}{%
  \begin{tikzpicture}
    \node[anchor=north west,text=primaria,inner xsep=0pt,
          font=\sffamily\bfseries\fontsize{30}{34}\selectfont] (t) at (0,0) {#1};
    \fill[destaque] ($(t.south west)+(0,-0.25)$) rectangle ++(2.2,-0.12);
    \fill[secundaria] ($(t.south west)+(2.2,-0.25)$) rectangle ++(1.2,-0.12);
  \end{tikzpicture}}
\titlespacing*{\chapter}{0pt}{-10pt}{28pt}

\titleformat{\section}{\sffamily\Large\bfseries\color{primaria}}
  {\tikz[baseline=(n.base)]\node[fill=primaria,text=white,rounded corners=4pt,
     inner xsep=6pt,inner ysep=4pt,font=\sffamily\bfseries\large](n){\thesection};}
  {0.6em}{#1}
\titleformat{name=\section,numberless}{\sffamily\Large\bfseries\color{primaria}}{}{0pt}{#1}
\titlespacing*{\section}{0pt}{22pt}{10pt}

\titleformat{\subsection}{\sffamily\large\bfseries\color{secundaria!80!black}}
  {\thesubsection}{0.7em}{#1}
\titlespacing*{\subsection}{0pt}{16pt}{6pt}

\titleformat{\subsubsection}[runin]{\sffamily\bfseries\color{tinta}}
  {}{0pt}{\textcolor{destaque}{\faAngleRight}\ #1.}
\titlespacing*{\subsubsection}{0pt}{10pt}{0.6em}
\setcounter{secnumdepth}{2}

% Capítulo sem número que entra no sumário e no cabeçalho
\newcommand{\secaoextra}[1]{%
  \cleardoublepage\phantomsection
  \chapter*{#1}\addcontentsline{toc}{chapter}{#1}\markboth{#1}{}}

%% ---------------------------------------------------------------------
%%  Sumário
%% ---------------------------------------------------------------------
\RequirePackage{titletoc}
\titlecontents{chapter}[0pt]
  {\addvspace{12pt}\sffamily\bfseries\large\color{primaria}}
  {\tikz[baseline=(n.base)]\node[fill=secundaria,text=white,rounded corners=3pt,
     minimum width=1.5em,inner sep=3pt,font=\sffamily\bfseries\normalsize](n){\thecontentslabel};\hspace{0.7em}}
  {}
  {\hfill\contentspage}
  [\addvspace{2pt}]
\titlecontents{section}[3.4em]
  {\sffamily\color{tinta}}
  {\contentslabel[\textcolor{secundaria!80!black}{\thecontentslabel}]{2.6em}}
  {}
  {\textcolor{cinza!60}{\titlerule*[0.7pc]{.}}\contentspage}
\setcounter{tocdepth}{1}
\addto\captionsbrazil{\renewcommand{\contentsname}{Sumário}}

%% ---------------------------------------------------------------------
%%  Cabeçalho e rodapé
%% ---------------------------------------------------------------------
\RequirePackage{fancyhdr}
\newcommand{\esq@numpagina}{%
  \tikz\node[fill=primaria,text=white,rounded corners=7pt,inner xsep=9pt,
    inner ysep=3pt,font=\sffamily\bfseries\footnotesize]{\thepage};}
\fancypagestyle{apostila}{%
  \fancyhf{}%
  \fancyhead[L]{\sffamily\footnotesize\color{cinza}\textcolor{secundaria}{\faInfinity}\ \@curso}%
  \fancyhead[R]{\sffamily\footnotesize\bfseries\color{primaria}\nouppercase{\leftmark}}%
  \fancyfoot[C]{\esq@numpagina}%
  \renewcommand{\headrule}{{\color{cinza!30}\hrule height 0.6pt}}%
}
\fancypagestyle{plain}{%
  \fancyhf{}%
  \fancyfoot[C]{\esq@numpagina}%
  \renewcommand{\headrule}{}%
}
\renewcommand{\chaptermark}[1]{\markboth{\thechapter.\ #1}{}}
\pagestyle{apostila}

%% ---------------------------------------------------------------------
%%  Listas
%% ---------------------------------------------------------------------
\RequirePackage[inline]{enumitem}
\setlist{itemsep=2pt,topsep=4pt}
\setlist[itemize,1]{label=\textcolor{secundaria}{\small\faCircle[regular]},leftmargin=1.6em}
\setlist[itemize,2]{label=\textcolor{destaque}{\scriptsize\faCaretRight},leftmargin=1.4em}
\setlist[enumerate,1]{label=\textcolor{primaria}{\sffamily\bfseries\arabic*.},leftmargin=1.8em}
\setlist[enumerate,2]{label=\textcolor{secundaria!80!black}{\sffamily\bfseries\alph*)},leftmargin=1.8em}
\newlist{alternativas}{enumerate}{1}
\setlist[alternativas]{label=\textcolor{primaria}{\sffamily\bfseries(\Alph*)},leftmargin=2.4em,itemsep=1pt}
% Itens em colunas que funcionam dentro das caixas (multicols NÃO funciona nelas):
%   \begin{itens}(3) \task ... \task ... \end{itens}
\RequirePackage{tasks}
\NewTasksEnvironment[label=\textcolor{secundaria!80!black}{\sffamily\bfseries\alph*)},
  label-width=1.3em,label-offset=0.4em,before-skip=2pt,after-skip=2pt]{itens}[\task](2)
\newlist{alternativas*}{enumerate*}{1}
\setlist[alternativas*]{label=\textcolor{primaria}{\sffamily\bfseries(\Alph*)},itemjoin={\hspace{1.6em}},before={\endgraf\noindent}}

%% ---------------------------------------------------------------------
%%  Caixas (tcolorbox)
%% ---------------------------------------------------------------------
\RequirePackage[most]{tcolorbox}

\tcbset{
  esq/comum/.style={enhanced jigsaw,breakable,before skip=14pt,after skip=14pt,
    fonttitle=\sffamily\bfseries\small,left=12pt,right=12pt,bottom=8pt},
  % caixa com etiqueta de título (definição, teorema...)
  esq/etiqueta/.style={esq/comum,
    colback=#1!5,colframe=#1,boxrule=0pt,arc=3pt,top=14pt,
    borderline west={3pt}{0pt}{#1},
    attach boxed title to top left={xshift=12pt,yshift*=-\tcboxedtitleheight/2},
    boxed title style={colback=#1,colframe=#1,boxrule=0pt,arc=3pt,
      left=7pt,right=7pt,top=2pt,bottom=2pt},
    coltitle=white},
  % caixa com ícone (dica, atenção...)
  esq/icone/.style 2 args={esq/comum,
    colback=#1!8,colframe=#1!8,boxrule=0pt,arc=6pt,left=46pt,top=10pt,
    overlay unbroken and first={
      \node[circle,fill=#1,text=white,minimum size=25pt,inner sep=0pt,font=\normalsize]
        at ([xshift=23pt,yshift=-20pt]frame.north west) {#2};}},
  highlight math style={enhanced,colback=secundaria!8,colframe=secundaria,
    boxrule=0.8pt,arc=4pt,left=8pt,right=8pt,top=6pt,bottom=6pt},
}

% --- Definições, teoremas & cia (contador comum, por capítulo) --------
\NewTColorBox[auto counter,number within=chapter]{definicao}{ o }{%
  esq/etiqueta=corDefinicao,
  title={Definição~\thetcbcounter\IfValueT{#1}{\ \textbullet\ #1}}}
\NewTColorBox[use counter from=definicao]{teorema}{ o }{%
  esq/etiqueta=corTeorema,
  title={Teorema~\thetcbcounter\IfValueT{#1}{\ \textbullet\ #1}}}
\NewTColorBox[use counter from=definicao]{proposicao}{ o }{%
  esq/etiqueta=corTeorema,
  title={Proposição~\thetcbcounter\IfValueT{#1}{\ \textbullet\ #1}}}
\NewTColorBox[use counter from=definicao]{propriedade}{ o }{%
  esq/etiqueta=corTeorema,
  title={Propriedade~\thetcbcounter\IfValueT{#1}{\ \textbullet\ #1}}}
\NewTColorBox[use counter from=definicao]{lema}{ o }{%
  esq/etiqueta=corTeorema,
  title={Lema~\thetcbcounter\IfValueT{#1}{\ \textbullet\ #1}}}
\NewTColorBox[use counter from=definicao]{corolario}{ o }{%
  esq/etiqueta=corTeorema,
  title={Corolário~\thetcbcounter\IfValueT{#1}{\ \textbullet\ #1}}}

% --- Demonstração ------------------------------------------------------
\renewcommand{\qedsymbol}{\textcolor{secundaria}{$\blacksquare$}}
\newcommand{\esq@proofname}{{\upshape\sffamily\bfseries\color{secundaria!80!black}Demonstração}}
\addto\captionsbrazil{\renewcommand{\proofname}{\esq@proofname}}
\renewcommand{\proofname}{\esq@proofname}

% --- Exemplo + resolução ----------------------------------------------
\NewTColorBox[auto counter,number within=chapter]{exemplo}{ o }{%
  blanker,breakable,before skip=14pt,after skip=14pt,
  left=14pt,top=2pt,bottom=2pt,
  borderline west={3pt}{0pt}{corExemplo},
  title={\textcolor{corExemplo}{\faPlay}\ \ Exemplo~\thetcbcounter%
    \IfValueT{#1}{\ \textcolor{cinza}{\mdseries\textbullet\ #1}}},
  detach title,coltitle=corExemplo,
  before upper={{\sffamily\bfseries\color{corExemplo}\tcbtitle}\par\smallskip}}
\NewDocumentEnvironment{resolucao}{}
  {\par\smallskip{\sffamily\bfseries\color{corExemplo!85!black}Resolução.}\ }
  {\hfill\textcolor{corExemplo}{\small$\blacktriangleleft$}\par}

% --- Exercício + gabarito ---------------------------------------------
%  \begin{exercicio}[Enem 2023]
%    enunciado ...
%  \tcblower
%    resposta (vai para o Gabarito no fim da apostila)
%  \end{exercicio}
\NewTColorBox[auto counter,number within=chapter]{exercicio}{ o }{%
  esq/comum,colback=cinzaclaro,colframe=cinzaclaro,boxrule=0pt,arc=6pt,top=16pt,
  attach boxed title to top left={xshift=12pt,yshift*=-\tcboxedtitleheight/2},
  boxed title style={colback=corExercicio,colframe=corExercicio,boxrule=0pt,arc=8pt,
    left=8pt,right=8pt,top=2pt,bottom=2pt},
  coltitle=white,
  title={\faPen\ \ Exercício~\thetcbcounter},
  before upper={\IfValueT{#1}{{\sffamily\bfseries\color{corExercicio!85!black}(#1)}\ }},
  lowerbox=ignored,
  savelowerto=\jobname-resp-\thetcbcounter.tex,
  record={\string\esqresposta{\thetcbcounter}{\jobname-resp-\thetcbcounter.tex}}}

% Gabarito: \gabarito no fim do documento lista as respostas de todos os exercícios
\newcommand{\esqresposta}[2]{%
  \par\noindent{\sffamily\bfseries\color{corExercicio}#1.}\enspace
  \InputIfFileExists{#2}{}{\textcolor{cinza}{---}}\par\smallskip}
\AtBeginDocument{\tcbstartrecording}
\newcommand{\gabarito}{%
  \tcbstoprecording
  \ifsemgabarito\else
    \secaoextra{Gabarito}\label{gabarito}
    \begin{multicols}{2}\raggedcolumns\raggedright\small
      \tcbinputrecords
    \end{multicols}
  \fi}

% Linhas para o aluno responder
\newcommand{\linhas}[1]{%
  \par\begingroup\color{cinza!45}%
  \foreach \esq@i in {1,...,#1}{\vspace{0.8cm}\hrule height 0.4pt}%
  \endgroup\vspace{0.3cm}}

% --- Caixas com ícone --------------------------------------------------
\newcommand{\esq@rotulo}[2]{{\sffamily\bfseries\color{#1!75!black}#2}\par\smallskip}
\NewTColorBox{dica}{ O{Dica} }{%
  esq/icone={corDica}{\faLightbulb[regular]},before upper=\esq@rotulo{corDica}{#1}}
\NewTColorBox{atencao}{ O{Atenção} }{%
  esq/icone={corAtencao}{\faExclamationTriangle},before upper=\esq@rotulo{corAtencao}{#1}}
\NewTColorBox{curiosidade}{ O{Você sabia?} }{%
  esq/icone={corCuriosidade}{\faBrain},before upper=\esq@rotulo{corCuriosidade}{#1}}
\NewTColorBox{nota}{ O{Observação} }{%
  esq/icone={corNota}{\faInfo},before upper=\esq@rotulo{corNota}{#1}}
\NewTColorBox{motivacao}{ O{No dia a dia} }{%
  esq/icone={corMotivacao}{\faGlobeAmericas},before upper=\esq@rotulo{corMotivacao}{#1}}
\NewTColorBox{nocalculo}{ O{Onde isso aparece no Cálculo} }{%
  esq/icone={corCalculo}{\faInfinity},before upper=\esq@rotulo{corCalculo}{#1}}
% Erros comuns: \erro{o que NÃO vale}{o que vale}
\NewTColorBox{erroscomuns}{ O{Erros comuns} }{%
  esq/icone={corErro}{\faTimes},before upper=\esq@rotulo{corErro}{#1}}
\newcommand{\erro}[2]{%
  \par\noindent
  \parbox[t]{0.47\linewidth}{\textcolor{corErro}{\faTimes}\enspace #1}\hfill
  \parbox[t]{0.47\linewidth}{\textcolor{corCerto}{\faCheck}\enspace #2}\par\medskip}

% --- Objetivos do capítulo --------------------------------------------
\NewTColorBox{objetivos}{ O{Neste capítulo você vai} }{%
  enhanced,colback=primaria,colframe=primaria,coltext=white,arc=8pt,boxrule=0pt,
  left=16pt,right=16pt,top=12pt,bottom=12pt,before skip=6pt,after skip=18pt,
  overlay={\begin{scope}\clip[rounded corners=8pt] (frame.south west) rectangle (frame.north east);
    \fill[secundaria,opacity=0.55] ([xshift=-6pt,yshift=-4pt]frame.south east) circle (42pt);
    \fill[destaque] ([xshift=-58pt,yshift=14pt]frame.south east) circle (5pt);\end{scope}},
  before upper={{\sffamily\bfseries\large\faBullseye\ \ #1}\par\smallskip
    \setlist[itemize,1]{label=\textcolor{ouro}{\faCheck},leftmargin=1.6em}}}

% --- Resumo ------------------------------------------------------------
\NewTColorBox{resumo}{ O{Resumo} }{%
  esq/comum,colback=white,colframe=corResumo,boxrule=1pt,arc=6pt,top=16pt,
  borderline={1pt}{2pt}{corResumo!40,dashed},
  attach boxed title to top center={yshift*=-\tcboxedtitleheight/2},
  boxed title style={colback=corResumo,colframe=corResumo,arc=8pt,boxrule=0pt,
    left=10pt,right=10pt,top=2pt,bottom=2pt},
  coltitle=white,title={\faBook\ \ #1}}

% --- Intervalos na reta -----------------------------------------------
%  \intervalo{tipo esq}{rótulo esq}{tipo dir}{rótulo dir}
%  tipo: f = fechado (bolinha cheia), a = aberto (bolinha vazia), i = infinito
\newcommand{\esq@ponto}[2]{%
  \if f#1\fill[corDefinicao] (#2,0) circle (2.4pt);%
  \else\filldraw[draw=corDefinicao,fill=white,line width=1pt] (#2,0) circle (2.4pt);\fi}
\newcommand{\intervalo}[4]{%
  \begin{tikzpicture}[baseline=-3pt]
    \draw[cinza!70,-{Stealth[length=4pt]}] (0,0) -- (3.2,0);
    \def\esq@xa{0.8}\def\esq@xb{2.4}%
    \if i#1\def\esq@xa{0.05}\fi
    \if i#3\def\esq@xb{3.05}\fi
    \draw[corDefinicao,line width=2.2pt] (\esq@xa,0) -- (\esq@xb,0);
    \if i#1\else\esq@ponto{#1}{\esq@xa}\node[below=3pt,font=\footnotesize] at (\esq@xa,0) {#2};\fi
    \if i#3\else\esq@ponto{#3}{\esq@xb}\node[below=3pt,font=\footnotesize] at (\esq@xb,0) {#4};\fi
  \end{tikzpicture}}

% --- Fórmula em destaque ----------------------------------------------
\newcommand{\formula}[1]{\[\tcbhighmath{#1}\]}

%% ---------------------------------------------------------------------
%%  Tabelas, legendas e links
%% ---------------------------------------------------------------------
% Cabeçalho de tabela:  \cabtab \cab{Coluna 1} & \cab{Coluna 2} \\
\newcommand{\cabtab}{\rowcolor{primaria}}
\newcommand{\cab}[1]{\textcolor{white}{\sffamily\bfseries #1}}
\newcolumntype{C}{>{\centering\arraybackslash}X}
\renewcommand{\arraystretch}{1.3}
\RequirePackage[font={small,sf},labelfont={bf,color=primaria},labelsep=endash]{caption}

\RequirePackage[hidelinks=false,colorlinks=true,linkcolor=primaria,
  urlcolor=secundaria!80!black,citecolor=destaque,bookmarksnumbered=true,
  pdfstartview=FitH]{hyperref}

\AtBeginDocument{\color{tinta}}

\endinput
