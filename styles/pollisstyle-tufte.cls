% The Tufte style: the layout of Edward Tufte's books, as in Kochenderfer and Wheeler's Algorithms for Optimization.
% A narrow column of text beside a wide margin that holds the sidenotes, the captions of figures, tables, algorithms
% and examples, and small figures; TeX Gyre Pagella, a Palatino, for text and mathematics; headings in italics and
% small capitals; black, with one dark red for numbers and links. Loaded by \documentclass[style=tufte]{pollis}.
%
% It knows the commands of every style of PollisTeX (pollisstyle-pollis.cls lists them). In this style \footnote and
% \sidenote are numbered notes in the margin, \marginnote an unnumbered one, a figure or a table is set where it is
% written with its caption in the margin beside it, marginfigure and margintable are set in the margin, and fullwidth
% spans the text and the margin, a figure or a table in it with its caption below, in the margin's column.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{pollisstyle-tufte}[2026/12/17 The Tufte style]
\def\pollis@paper{a4paper}
\DeclareOption{a4paper}{\def\pollis@paper{a4paper}}
\DeclareOption{letterpaper}{\def\pollis@paper{letterpaper}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[10pt]{article}

\RequirePackage[\pollis@paper,left=22mm,textwidth=113mm,marginparsep=7mm,marginparwidth=52mm,
  top=22mm,bottom=24mm,headsep=9mm,footskip=10mm]{geometry}
\RequirePackage{amsmath}
\RequirePackage{fontspec}
\RequirePackage{unicode-math}
\setmainfont{texgyrepagella}[Extension=.otf, UprightFont=*-regular, BoldFont=*-bold, ItalicFont=*-italic,
  BoldItalicFont=*-bolditalic]
\setsansfont{texgyreheros}[Extension=.otf, UprightFont=*-regular, BoldFont=*-bold, ItalicFont=*-italic,
  BoldItalicFont=*-bolditalic, Scale=MatchLowercase]
\setmonofont{lmmono10-regular.otf}[Scale=MatchLowercase]
\setmathfont{texgyrepagella-math.otf}
\linespread{1.1}
\RequirePackage{microtype}
\RequirePackage{etoolbox}
\RequirePackage{graphicx}
\RequirePackage[table]{xcolor}
\RequirePackage{tikz}
\RequirePackage[most]{tcolorbox}
\RequirePackage{fontawesome5}
\RequirePackage{array,tabularx,booktabs}
\RequirePackage{enumitem}
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}
\RequirePackage{titletoc}
\RequirePackage{marginnote}
\RequirePackage{marginfix}
\RequirePackage{changepage}
\RequirePackage[hidelinks]{hyperref}

% Code: Latin Modern Mono, its caret flat, the caret of Inconsolata in its width (as in the Pollis style)
\newfontfamily\codecaretfont{Inconsolatazi4-Regular.otf}
\newXeTeXintercharclass\codecaretclass
\XeTeXcharclass`\^=\codecaretclass
\newcommand{\codecaret@begin}{\ifx\f@family\ttdefault
  \begingroup\def\codecaret@open{}\dimen@=\fontcharwd\font`0\codecaretfont
  \advance\dimen@-\fontcharwd\font`\^\kern.5\dimen@\fi}
\newcommand{\codecaret@end}{\ifdefined\codecaret@open\kern.5\dimen@\endgroup\fi}
\XeTeXinterchartoks 0 \codecaretclass = {\codecaret@begin}
\XeTeXinterchartoks 4095 \codecaretclass = {\codecaret@begin}
\XeTeXinterchartoks \codecaretclass 0 = {\codecaret@end}
\XeTeXinterchartoks \codecaretclass 4095 = {\codecaret@end}
\XeTeXinterchartoks \codecaretclass \codecaretclass = {\codecaret@end\codecaret@begin}
\XeTeXinterchartokenstate=1

% ---------------------------------------------------------------- colours
% Black and greys, and one dark red; the colours a document of the Pollis style names are given here too, so that it
% compiles in this style unchanged
\definecolor{ink}{HTML}{1A1A1A}
\definecolor{soft}{HTML}{6A6A6A}
\definecolor{accent}{HTML}{8B2A22}
\definecolor{shade}{HTML}{F3F3F1}
\colorlet{navy}{ink}
\colorlet{pblue}{accent}
\colorlet{deepamber}{accent}
\colorlet{amber}{accent!60}
\colorlet{pale}{shade}
\definecolor{agree}{HTML}{3C6E47}
\definecolor{differ}{HTML}{8B2A22}
\definecolor{logonavy}{HTML}{173D63}
\definecolor{logodark}{HTML}{C98A1E}
\definecolor{logoamber}{HTML}{F2B446}
\definecolor{logocream}{HTML}{FEEFD2}
\AtBeginDocument{\color{ink}}

\setlength{\parindent}{1.2em}
\setlength{\parskip}{0pt}
\setlist{nosep,leftmargin=*,itemsep=2pt,topsep=3pt}
\renewcommand{\arraystretch}{1.15}

% Small capitals, spaced out
\newcommand{\pollis@caps}[1]{{\addfontfeature{LetterSpace=6}\scshape\MakeLowercase{#1}}}

% ---------------------------------------------------------------- the margin
\newcommand{\pollis@marginfont}{\footnotesize\linespread{1.05}\selectfont\raggedright\setlength{\parindent}{0pt}\setlength{\parskip}{2pt}}
\renewcommand*{\marginfont}{\pollis@marginfont}
% A note in the margin beside the current line: \marginpar in the running text, which marginfix keeps from
% overlapping, \marginnote inside boxes and floats, where \marginpar cannot go
\newcommand{\pollis@margin}[1]{\ifinner\marginnote{#1}\else\marginpar{\pollis@marginfont #1}\fi}
\newcounter{sidenote}
\newcommand{\sidenote}[1]{%
  \refstepcounter{sidenote}\textsuperscript{\thesidenote}%
  \pollis@margin{\textsuperscript{\thesidenote}\,#1}}
\renewcommand{\footnote}[1]{\sidenote{#1}}
\let\pollis@marginnote\marginnote
\renewcommand{\marginnote}[2][]{\pollis@margin{#2}}
% A figure or a table is set where it is written, as in Tufte's books, not floated: its content in a box, its caption
% kept until the end and set in the margin level with its top, on the same page
\newsavebox{\pollis@floatbox}
% A caption in the margin for a box set just above it: marginfix sets a note in the margin of the page on which TeX
% finds it, so the caption comes after the box, on the page the box went to, and is moved up by the box's height (#1)
% to stand level with its top, stacked with the other notes there
\newcommand{\pollis@boxcaption}[2]{{\mparshift{-\dimexpr#1\relax}\pollis@margin{#2}}}
% For a figure or a table the caption stands as high as the space between the box and the line above it (the
% \baselineskip glue), reckoned before the box is set
\newdimen\pollis@captionlift
\newcommand{\pollis@captioned}[2]{%
  \par\pollis@captionlift\dimexpr\baselineskip-\prevdepth-\ht#1\relax
  \ifdim\prevdepth<\z@\pollis@captionlift\dimexpr\topskip-\ht#1\relax\fi
  \ifdim\pollis@captionlift<\lineskiplimit\pollis@captionlift\lineskip\fi
  \noindent\usebox{#1}\par\pollis@boxcaption{\ht#1+\dp#1+\pollis@captionlift}{#2}}
% For a figure or a table across the text and the margin (fullwidth) the caption is set below the box, in the
% margin's column, kept on the box's page
\newcommand{\pollis@belowcaption}[2]{%
  \noindent\usebox{#1}\par\nobreak\smallskip
  \noindent\hfill\parbox[t]{\marginparwidth}{\pollis@marginfont #2}\par}
\newcommand{\pollis@storecaption}[2][]{%
  \refstepcounter{\@captype}%
  \protected@xdef\pollis@caption{{\protect\pollis@caps{\csname\@captype name\endcsname}~\csname the\@captype\endcsname.}\enspace\unexpanded{#2}}%
  \addcontentsline{\csname ext@\@captype\endcsname}{\@captype}{\protect\numberline{\csname the\@captype\endcsname}{#2}}}
\newcommand{\pollis@floatbegin}[1]{%
  \par\addvspace{\intextsep}\begingroup\def\@captype{#1}\gdef\pollis@caption{}%
  \let\caption\pollis@storecaption
  \begin{lrbox}{\pollis@floatbox}\begin{minipage}[t]{\linewidth}\vspace{0pt}\centering}
\newcommand{\pollis@floatend}{%
  \end{minipage}\end{lrbox}%
  \ifx\pollis@caption\@empty\noindent\usebox{\pollis@floatbox}\par
  \else\ifpollis@fullwidth\pollis@belowcaption{\pollis@floatbox}{\pollis@caption}%
  \else\pollis@captioned{\pollis@floatbox}{\pollis@caption}\fi\fi
  \endgroup\addvspace{\intextsep}}
\renewenvironment{figure}[1][]{\pollis@floatbegin{figure}}{\pollis@floatend}
\renewenvironment{table}[1][]{\pollis@floatbegin{table}}{\pollis@floatend}
% A figure or table in the margin, its caption below it
\newsavebox{\pollis@marginbox}
\newcommand{\pollis@margincaption}[2][]{%
  \refstepcounter{\@captype}\par\smallskip
  {\pollis@caps{\csname\@captype name\endcsname}~\csname the\@captype\endcsname.}\enspace #2\par}
\newcommand{\pollis@placemargin}{%
  \ifdim\pollis@offset=0pt\pollis@margin{\usebox{\pollis@marginbox}}\else\pollis@marginnote{\usebox{\pollis@marginbox}}[\pollis@offset]\fi}
\newenvironment{marginfigure}[1][0pt]{%
  \def\pollis@offset{#1}%
  \begin{lrbox}{\pollis@marginbox}\begin{minipage}{\marginparwidth}\pollis@marginfont
  \def\@captype{figure}\let\caption\pollis@margincaption}
  {\end{minipage}\end{lrbox}\pollis@placemargin}
\newenvironment{margintable}[1][0pt]{%
  \def\pollis@offset{#1}%
  \begin{lrbox}{\pollis@marginbox}\begin{minipage}{\marginparwidth}\pollis@marginfont
  \def\@captype{table}\let\caption\pollis@margincaption}
  {\end{minipage}\end{lrbox}\pollis@placemargin}
% Across the text and the margin. The margin is on the right of every page (adjustwidth, not adjustwidth*, which
% would widen an even page to the left). A figure or a table in it covers the margin too, so its caption goes below
% it, in the margin's column
\newif\ifpollis@fullwidth
\newenvironment{fullwidth}
  {\begin{adjustwidth}{}{-\dimexpr\marginparwidth+\marginparsep\relax}\pollis@fullwidthtrue}
  {\end{adjustwidth}}

% ---------------------------------------------------------------- what the document says about itself
\def\pollis@subtitle{}
\def\pollis@kicker{}
\def\pollis@series{}
\def\pollis@license{}
\def\pollis@credit{}
\def\pollis@contact{}
\newcommand{\subtitle}[1]{\def\pollis@subtitle{#1}}
\newcommand{\kicker}[1]{\def\pollis@kicker{#1}}
\newcommand{\series}[1]{\def\pollis@series{#1}}
\newcommand{\license}[1]{\def\pollis@license{#1}}
\newcommand{\credit}[1]{\def\pollis@credit{#1}}
\newcommand{\contact}[1]{\def\pollis@contact{#1}}

% The Pollis logo, redrawn so it prints sharply at any size
\newcommand{\pollislogo}[1]{%
  \begin{tikzpicture}[x=#1/512,y=-#1/512,baseline=(current bounding box.center)]
    \fill[logonavy] (0,0) rectangle (512,512);
    \fill[logodark] (36,422) -- (104,256) -- (172,422) -- cycle;
    \fill[logoamber] (104,422) -- (203,180) -- (302,422) -- cycle;
    \fill[logocream] (203,422) -- (339,89) -- (476,422) -- cycle;
  \end{tikzpicture}}

% The running head, across the text and the margin: the topic (in a series, Pollis and the series) and the page
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0pt}
\fancyhfoffset[RO,LE]{\dimexpr\marginparsep+\marginparwidth\relax}
\newcommand{\pollis@running}{\ifx\pollis@series\@empty\pollis@kicker\else Pollis\enspace\pollis@series\fi}
\fancyhead[LO,RE]{\small\color{soft}\pollis@caps{\pollis@running}}
\fancyhead[RO,LE]{\small\color{soft}\thepage}
\fancypagestyle{plain}{\fancyhf{}}

% The top of the first page: the topic in small capitals (in a series, Pollis and the series, the logo in the margin),
% the title in italics, the line below it, the author and the date
\renewcommand{\maketitle}{%
  \thispagestyle{plain}%
  \hypersetup{pdftitle={\@title}}%
  \ifx\pollis@series\@empty\else
    \marginnote{\pollislogo{12mm}}{\color{soft}\pollis@caps{Pollis\enspace\pollis@series}}\par\vspace{2pt}
  \fi
  \ifx\pollis@kicker\@empty\else{\color{accent}\pollis@caps{\pollis@kicker}}\par\vspace{6pt}\fi
  {\raggedright\fontsize{24}{29}\selectfont\itshape\@title\par}\vspace{8pt}
  \ifx\pollis@subtitle\@empty\else{\raggedright\large\color{soft}\pollis@subtitle\par}\vspace{6pt}\fi
  {\color{soft}\itshape\@author\enspace\textperiodcentered\enspace\@date\par}
  \vspace{10mm}}

% Key facts below the title, between two thin rules: \begin{factsheet} \fact{Purpose}{...} \end{factsheet}
\newcommand{\fact}[2]{#1 & #2\\}
\newenvironment{factsheet}{%
  \par\noindent\small
  \begin{tabular}{@{}>{\leavevmode\color{soft}\scshape\addfontfeature{LetterSpace=4}}p{24mm}>{\leavevmode}p{\dimexpr\linewidth-24mm-2\tabcolsep\relax}@{}}
  \toprule}
  {\bottomrule\end{tabular}\par\medskip}

% ---------------------------------------------------------------- headings
% Parts (I, II..., each from a new page) in small capitals and italics, sections (1, 2...) and subsections (1.1...)
% in italics, numbers in dark red, run-in subsubsections; the Appendix; the back matter, its sections unnumbered
\setcounter{secnumdepth}{2}
\setcounter{tocdepth}{2}
\titleformat{\section}{\Large\itshape}{\upshape\color{accent}\thesection}{0.7em}{}
\titleformat{\subsection}{\large\itshape}{\upshape\color{accent}\thesubsection}{0.6em}{}
\titleformat{\subsubsection}[runin]{\normalsize\itshape}{}{0pt}{}[.]
\titlespacing*{\section}{0pt}{16pt}{6pt}
\titlespacing*{\subsection}{0pt}{11pt}{4pt}
\titlespacing*{\subsubsection}{0pt}{6pt}{0.6em}
\renewcommand{\thepart}{\Roman{part}}
\renewcommand{\part}[1]{%
  \clearpage\refstepcounter{part}\phantomsection
  \addcontentsline{toc}{part}{\texorpdfstring{\protect\numberline{\thepart}#1}{\partname\space\thepart: #1}}%
  {\color{accent}\pollis@caps{\partname\enspace\thepart}}\par\vspace{4pt}
  {\raggedright\fontsize{22}{27}\selectfont\itshape #1\par}\vspace{14pt}}
\let\pollis@appendix\appendix
\renewcommand{\appendix}{%
  \clearpage\pollis@appendix\phantomsection
  \addcontentsline{toc}{part}{\appendixname}%
  {\raggedright\fontsize{22}{27}\selectfont\itshape\appendixname\par}\vspace{14pt}}
\newcommand{\backmatter}{\clearpage\addtocontents{toc}{\protect\addvspace{10pt}}\setcounter{secnumdepth}{-1}}
\newcommand{\mainmatter}{\clearpage\ifodd\value{page}\else\thispagestyle{empty}\null\clearpage\fi}
% The Contents: parts in small capitals, sections with their numbers, the page close to the title
\titlecontents{part}[0pt]{\addvspace{8pt}\color{accent}\scshape\addfontfeature{LetterSpace=4}}{\contentslabel[\MakeLowercase{\thecontentslabel}]{2em}}{}{\hspace{1em}\contentspage}[\addvspace{2pt}]
\titlecontents{section}[2em]{\addvspace{1pt}}{\contentslabel{2em}}{}{\hspace{1em}{\color{soft}\contentspage}}
\titlecontents{subsection}[4.4em]{\small}{\contentslabel{2.4em}}{}{\hspace{1em}{\color{soft}\contentspage}}
\titlecontents{figure}[2em]{\small}{\contentslabel{2em}}{}{\hspace{1em}{\color{soft}\contentspage}}
\titlecontents{table}[2em]{\small}{\contentslabel{2em}}{}{\hspace{1em}{\color{soft}\contentspage}}

% ---------------------------------------------------------------- in the text
\newcommand{\gt}{\,{\color{accent}›}\,}
\newcommand{\menupath}[1]{{\itshape #1}}
\newcommand{\fn}[1]{\texttt{#1}}
\newcommand{\package}[2]{\href{#2}{\fn{#1.jl}}}
% The list of references, as \bibliography{file} sets it in the citation style chosen: small, ragged, its entries
% hanging; citations in the text in dark red
\newcommand{\pollis@bibsetup}{%
  \renewcommand{\bibfont}{\footnotesize\raggedright}\setlength{\bibsep}{2pt}\setlength{\bibhang}{1.5em}%
  \hypersetup{colorlinks, linkcolor=., urlcolor=., citecolor=accent, filecolor=.}}
\newcommand{\nmcite}[2]{\hyperlink{ref:#1}{\color{accent}#2}}
\newcommand{\nmref}[2]{\raisebox{1.1em}[0pt][0pt]{\hypertarget{ref:#1}{}}#2\par}
\newcommand{\nmdoi}[1]{\href{https://doi.org/#1}{\color{accent}doi:#1}}

% Boxes: pbox, a thin rule on its left; nbox, shaded
\newtcolorbox{pbox}[2][]{enhanced, colback=white, colframe=soft, boxrule=0pt, leftrule=0.8pt, sharp corners,
  left=8pt, right=0pt, top=2pt, bottom=2pt, fontupper=\small\raggedright,
  before upper={{\itshape #2}\par\smallskip}, #1}
\newtcolorbox{nbox}[2][]{enhanced, colback=shade, colframe=shade, boxrule=0pt, sharp corners,
  left=8pt, right=8pt, top=6pt, bottom=6pt, fontupper=\small\raggedright,
  before upper={{\color{accent}\pollis@caps{#2}}\par\smallskip}, #1}

% An algorithm (its code, shaded) and an example (between two thin rules), each numbered, its caption in the margin
% level with its top: \begin{algorithm}{Gradient descent.} ... \end{algorithm}. A document that defines an algorithm or
% an example of its own keeps it.
% The caption is placed after the box, as a figure's is, so that it is on the box's page, between the box and the
% space tcolorbox leaves below it (its default, noparskip)
\newcommand{\pollis@boxedafter}{\tcb@parfillskip@check\par\pollis@boxcaption{\tcb@height+\smallskipamount+\lineskip}{\pollis@boxedcaption}\smallskip}
\newenvironment{pollis@algorithm}[1]{%
  \par\refstepcounter{algorithm}\def\pollis@boxedcaption{{\pollis@caps{Algorithm}~\thealgorithm.}\enspace #1}%
  \begin{tcolorbox}[enhanced, colback=shade, colframe=shade, boxrule=0pt, sharp corners, left=6pt, right=6pt,
    top=4pt, bottom=4pt, fontupper=\small, after=\pollis@boxedafter]}
  {\end{tcolorbox}}
\newenvironment{pollis@example}[1]{%
  \par\refstepcounter{example}\def\pollis@boxedcaption{{\pollis@caps{Example}~\theexample.}\enspace #1}%
  \begin{tcolorbox}[enhanced, colback=white, colframe=soft, boxrule=0pt, toprule=0.5pt, bottomrule=0.5pt,
    sharp corners, left=0pt, right=0pt, top=5pt, bottom=5pt, fontupper=\small, after=\pollis@boxedafter]}
  {\end{tcolorbox}}
\AtEndPreamble{%
  \@ifundefined{algorithm}{\newcounter{algorithm}\let\algorithm\pollis@algorithm\let\endalgorithm\endpollis@algorithm}{}%
  \@ifundefined{example}{\newcounter{example}\let\example\pollis@example\let\endexample\endpollis@example}{}}

% Value tables: published beside Julia
\newenvironment{valuetable}[1]{%
  \par\small\tabularx{\linewidth}{#1}\toprule}{\bottomrule\endtabularx\par}
\newcommand{\ok}{{\color{agree}\faCheck}}
\newcommand{\no}{{\color{differ}\faTimes}}

% The foot of the last page: the credit, the copyright and licence, the date; in a series, the logo in the margin
\newcommand{\makecredit}{%
  \par\vfill
  {\footnotesize\color{soft}\setlength{\parindent}{0pt}%
  \ifx\pollis@series\@empty\else\marginnote{\pollislogo{9mm}\ifx\pollis@contact\@empty\else\par\vspace{2pt}\pollis@contact\fi}\fi
  \ifx\pollis@credit\@empty\else\pollis@credit\par\fi
  \textcopyright\ \@author
  \ifx\pollis@license\@empty\else\enspace\textperiodcentered\enspace Licensed under \pollis@license\fi
  \enspace\textperiodcentered\enspace\@date
  \ifx\pollis@series\@empty\ifx\pollis@contact\@empty\else\enspace\textperiodcentered\enspace\pollis@contact\fi\fi\par}}
