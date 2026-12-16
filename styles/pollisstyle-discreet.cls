% The discreet style: a quiet, modern look. Libertinus for text and mathematics on one column with wide margins;
% headings in Source Sans Pro, of regular weight; no running head, the page number alone at the foot; captions,
% labels and numbers in a muted blue; greys, no rules and no frames. Loaded by \documentclass[style=discreet]{pollis}.
%
% It knows the commands of every style of PollisTeX (pollisstyle-pollis.cls lists them). In this style \sidenote is a
% footnote and \marginnote an unnumbered one, marginfigure and margintable are set in the text, 45 mm wide, their
% captions beside them, and fullwidth spans the text.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{pollisstyle-discreet}[2026/12/17 The discreet style]
\def\pollis@paper{a4paper}
\DeclareOption{a4paper}{\def\pollis@paper{a4paper}}
\DeclareOption{letterpaper}{\def\pollis@paper{letterpaper}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[10pt]{article}

\RequirePackage[\pollis@paper,textwidth=132mm,hcentering,top=28mm,bottom=30mm,footskip=14mm]{geometry}
\RequirePackage{amsmath}
\RequirePackage{fontspec}
\RequirePackage{unicode-math}
\setmainfont{LibertinusSerif}[Extension=.otf, UprightFont=*-Regular, BoldFont=*-Semibold, ItalicFont=*-Italic,
  BoldItalicFont=*-SemiboldItalic]
\setsansfont{SourceSansPro}[Extension=.otf, UprightFont=*-Regular, BoldFont=*-Semibold, ItalicFont=*-RegularIt,
  BoldItalicFont=*-SemiboldIt, Scale=MatchLowercase]
\newfontfamily\pollis@light{SourceSansPro}[Extension=.otf, UprightFont=*-Light, ItalicFont=*-LightIt,
  BoldFont=*-Regular, Scale=MatchLowercase]
\setmonofont{lmmono10-regular.otf}[Scale=MatchLowercase]
\setmathfont{LibertinusMath-Regular.otf}
\linespread{1.12}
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
% A soft black, greys and one muted blue; the colours a document of the Pollis style names are given here too, so that
% it compiles in this style unchanged
\definecolor{ink}{HTML}{2B2B2B}
\definecolor{soft}{HTML}{7A7A7A}
\definecolor{accent}{HTML}{4F6E8C}
\definecolor{shade}{HTML}{F3F4F6}
\colorlet{navy}{ink}
\colorlet{pblue}{accent}
\colorlet{deepamber}{accent}
\colorlet{amber}{accent!45}
\colorlet{pale}{shade}
\definecolor{agree}{HTML}{4E7D5B}
\definecolor{differ}{HTML}{A24A43}
\definecolor{logonavy}{HTML}{173D63}
\definecolor{logodark}{HTML}{C98A1E}
\definecolor{logoamber}{HTML}{F2B446}
\definecolor{logocream}{HTML}{FEEFD2}
\AtBeginDocument{\color{ink}}

\setlength{\parindent}{1.2em}
\setlength{\parskip}{0pt}
\setlist{itemsep=1pt,topsep=4pt,leftmargin=*}
\renewcommand{\arraystretch}{1.15}

% A label in light grey capitals, spaced out: the topic, the parts, the labels of the key facts
\newcommand{\pollis@label}[1]{{\sffamily\addfontfeature{LetterSpace=8}\MakeUppercase{#1}}}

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

% No running head: the page number alone, small and grey, at the foot
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0pt}
\fancyfoot[C]{\footnotesize\sffamily\color{soft}\thepage}
\fancypagestyle{plain}{\fancyhf{}\fancyfoot[C]{\footnotesize\sffamily\color{soft}\thepage}}
\renewcommand{\footnoterule}{\vspace*{-3pt}{\color{soft!50}\hrule width 20mm height 0.3pt}\vspace*{2.6pt}}

% The top of the first page, ranged left: in a series, the logo, Pollis and the series; the topic in grey capitals;
% the title in Source Sans Pro Light; the line below it in grey italics; the author and the date
\renewcommand{\maketitle}{%
  \thispagestyle{plain}%
  \hypersetup{pdftitle={\@title}}%
  {\raggedright
  \ifx\pollis@series\@empty\else
    \pollislogo{4.5mm}\enspace{\small\color{soft}\sffamily Pollis\enspace\pollis@series}\par\vspace{9mm}
  \fi
  \ifx\pollis@kicker\@empty\else{\footnotesize\color{accent}\pollis@label{\pollis@kicker}}\par\vspace{3mm}\fi
  {\pollis@light\fontsize{25}{30}\selectfont\@title\par}\vspace{3mm}
  \ifx\pollis@subtitle\@empty\else{\large\itshape\color{soft}\pollis@subtitle\par}\vspace{4mm}\fi
  {\small\sffamily\color{soft}\@author\enspace\textperiodcentered\enspace\@date\par}}
  \vspace{9mm}}

% Key facts below the title, with no box and no rules: each label in small grey capitals beside its text
\newcommand{\fact}[2]{\pollis@label{#1} & #2\\[2pt]}
\newenvironment{factsheet}{%
  \par\noindent\small
  \begin{tabular}{@{}>{\leavevmode\footnotesize\color{soft}}p{24mm}>{\leavevmode}p{\dimexpr\linewidth-24mm-2\tabcolsep\relax}@{}}}
  {\end{tabular}\par\bigskip}

% ---------------------------------------------------------------- headings
% Headings in Source Sans Pro of regular weight, their numbers in the muted blue; parts (Part I, II...) in the running
% text, the word Part in grey capitals; run-in subsubsections in italics; the Appendix; the back matter, its sections
% unnumbered
\setcounter{secnumdepth}{2}
\setcounter{tocdepth}{2}
\titleformat{\section}{\sffamily\Large}{\color{accent}\thesection}{0.8em}{}
\titleformat{\subsection}{\sffamily\large}{\color{accent}\thesubsection}{0.7em}{}
\titleformat{\subsubsection}[runin]{\normalsize\itshape}{}{0pt}{}[.]
\titlespacing*{\section}{0pt}{20pt plus 4pt minus 2pt}{7pt}
\titlespacing*{\subsection}{0pt}{14pt plus 3pt minus 2pt}{5pt}
\titlespacing*{\subsubsection}{0pt}{8pt plus 2pt}{0.7em}
\renewcommand{\thepart}{\Roman{part}}
\renewcommand{\part}[1]{%
  \par\addvspace{12mm}\refstepcounter{part}%
  {\raggedright\phantomsection{\footnotesize\color{accent}\pollis@label{\partname\enspace\thepart}}\par\nobreak\vspace{2mm}%
  {\pollis@light\fontsize{20}{24}\selectfont #1\par}}%
  \addcontentsline{toc}{part}{\texorpdfstring{\protect\numberline{\thepart}#1}{\partname\space\thepart: #1}}%
  \nobreak\vspace{6mm}\@afterheading}
\let\pollis@appendix\appendix
\renewcommand{\appendix}{%
  \par\addvspace{12mm}\pollis@appendix
  {\raggedright\phantomsection\pollis@light\fontsize{20}{24}\selectfont\appendixname\par}%
  \addcontentsline{toc}{part}{\appendixname}%
  \nobreak\vspace{6mm}\@afterheading}
\newcommand{\backmatter}{\par\addtocontents{toc}{\protect\addvspace{8pt}}\setcounter{secnumdepth}{-1}}
\newcommand{\mainmatter}{\clearpage\ifodd\value{page}\else\thispagestyle{empty}\null\clearpage\fi}
% The Contents: parts in blue capitals, sections and subsections with their numbers, the pages in grey on the right
\titlecontents{part}[0pt]{\addvspace{10pt}\footnotesize\color{accent}\sffamily\addfontfeature{LetterSpace=8}}{\MakeUppercase{\partname}\enspace\thecontentslabel\quad\MakeUppercase}{\MakeUppercase}{\hfill\color{soft}\contentspage}[\addvspace{3pt}]
\titlecontents{section}[2em]{\addvspace{1pt}}{\contentslabel{2em}}{}{\hfill{\color{soft}\contentspage}}
\titlecontents{subsection}[4.4em]{\small}{\contentslabel{2.4em}}{}{\hfill{\color{soft}\contentspage}}
\titlecontents{figure}[2em]{\small}{\contentslabel{2em}}{}{\hfill{\color{soft}\contentspage}}
\titlecontents{table}[2em]{\small}{\contentslabel{2em}}{}{\hfill{\color{soft}\contentspage}}

% ---------------------------------------------------------------- captions: small, the label in the muted blue
\newcommand{\pollis@captionlabel}[1]{{\sffamily\color{accent}#1}}
\long\def\@makecaption#1#2{%
  \vskip\abovecaptionskip
  {\small\pollis@captionlabel{#1}\enspace #2\par}%
  \vskip\belowcaptionskip}

% ---------------------------------------------------------------- notes, which this style sets as footnotes, and
% figures and tables for the margin, which it sets in the text, where they are written, 45 mm wide, their captions
% beside them
\newcommand{\sidenote}[1]{\footnote{#1}}
\newcommand{\marginnote}[2][]{\begingroup\renewcommand{\thefootnote}{}\footnotetext{#2}\endgroup}
\newsavebox{\pollis@marginbox}
\newcommand{\pollis@sidecaption}[2][]{%
  \refstepcounter{\@captype}%
  \protected@xdef\pollis@caption{\protect\pollis@captionlabel{\csname\@captype name\endcsname~\csname the\@captype\endcsname}\enspace\unexpanded{#2}}%
  \addcontentsline{\csname ext@\@captype\endcsname}{\@captype}{\protect\numberline{\csname the\@captype\endcsname}{#2}}}
\newcommand{\pollis@marginbegin}[1]{%
  \par\medskip\begingroup\def\@captype{#1}\gdef\pollis@caption{}\let\caption\pollis@sidecaption
  \begin{lrbox}{\pollis@marginbox}\begin{minipage}[t]{45mm}\vspace{0pt}\centering}
\newcommand{\pollis@marginend}{%
  \end{minipage}\end{lrbox}%
  \noindent\usebox{\pollis@marginbox}\hspace{6mm}%
  \begin{minipage}[t]{\dimexpr\linewidth-51mm\relax}\vspace{0pt}\small\raggedright\pollis@caption\end{minipage}\par
  \endgroup\medskip}
\newenvironment{marginfigure}[1][]{\pollis@marginbegin{figure}}{\pollis@marginend}
\newenvironment{margintable}[1][]{\pollis@marginbegin{table}}{\pollis@marginend}
\newenvironment{fullwidth}{}{}
% Figures and tables centred, as in every style
\g@addto@macro\@floatboxreset{\centering}

% ---------------------------------------------------------------- in the text
\newcommand{\gt}{\,{\color{soft}›}\,}
\newcommand{\menupath}[1]{\textsf{#1}}
\newcommand{\fn}[1]{\texttt{#1}}
\newcommand{\package}[2]{\href{#2}{\fn{#1.jl}}}
% The list of references, as \bibliography{file} sets it in the citation style chosen: small, ragged, its entries
% hanging; citations and links to the web in the muted blue
\newcommand{\pollis@bibsetup}{%
  \renewcommand{\bibfont}{\small\raggedright}\setlength{\bibsep}{2pt}\setlength{\bibhang}{1.5em}%
  \hypersetup{colorlinks, linkcolor=., urlcolor=accent, citecolor=accent, filecolor=accent}}
\newcommand{\nmcite}[2]{\hyperlink{ref:#1}{\color{accent}#2}}
\newcommand{\nmref}[2]{\raisebox{1.1em}[0pt][0pt]{\hypertarget{ref:#1}{}}#2\par}
\newcommand{\nmdoi}[1]{\href{https://doi.org/#1}{\color{accent}doi:#1}}

% Boxes, with no frame: pbox on a pale grey; nbox with a thin grey line on its left
\newtcolorbox{pbox}[2][]{enhanced, colback=shade, colframe=shade, boxrule=0pt, sharp corners,
  left=8pt, right=8pt, top=6pt, bottom=6pt, fontupper=\small\raggedright,
  before upper={{\sffamily #2}\par\smallskip}, #1}
\newtcolorbox{nbox}[2][]{enhanced, colback=white, colframe=soft!60, boxrule=0pt, leftrule=0.6pt, sharp corners,
  left=8pt, right=0pt, top=2pt, bottom=2pt, fontupper=\small\raggedright,
  before upper={{\sffamily\color{accent}#2}\par\smallskip}, #1}

% An algorithm (its code on a pale grey) and an example (a thin line on its left), each numbered, its caption above it:
% \begin{algorithm}{Gradient descent.} ... \end{algorithm}. A document that defines an algorithm or an example of its
% own keeps it.
\newenvironment{pollis@algorithm}[1]{%
  \par\refstepcounter{algorithm}%
  \begin{tcolorbox}[enhanced, colback=shade, colframe=shade, boxrule=0pt, sharp corners, left=8pt, right=8pt,
    top=6pt, bottom=6pt, fontupper=\small,
    before upper={{\pollis@captionlabel{Algorithm \thealgorithm}\enspace #1}\par\smallskip}]}
  {\end{tcolorbox}}
\newenvironment{pollis@example}[1]{%
  \par\refstepcounter{example}%
  \begin{tcolorbox}[enhanced, colback=white, colframe=accent!60, boxrule=0pt, leftrule=0.6pt, sharp corners,
    left=8pt, right=0pt, top=2pt, bottom=2pt, fontupper=\small,
    before upper={{\pollis@captionlabel{Example \theexample}\enspace #1}\par\smallskip}]}
  {\end{tcolorbox}}
\AtEndPreamble{%
  \@ifundefined{algorithm}{\newcounter{algorithm}\let\algorithm\pollis@algorithm\let\endalgorithm\endpollis@algorithm}{}%
  \@ifundefined{example}{\newcounter{example}\let\example\pollis@example\let\endexample\endpollis@example}{}}

% Value tables: published beside Julia
\newenvironment{valuetable}[1]{%
  \par\small\tabularx{\linewidth}{#1}\toprule}{\bottomrule\endtabularx\par}
\newcommand{\ok}{{\color{agree}\faCheck}}
\newcommand{\no}{{\color{differ}\faTimes}}

% The foot of the last page: the credit, the copyright and licence, the date; in a series, the logo
\newcommand{\makecredit}{%
  \par\vfill
  \begin{minipage}[b]{0.8\linewidth}\footnotesize\sffamily\color{soft}\setlength{\parindent}{0pt}%
  \ifx\pollis@credit\@empty\else\pollis@credit\par\fi
  \textcopyright\ \@author
  \ifx\pollis@license\@empty\else\enspace\textperiodcentered\enspace Licensed under \pollis@license\fi
  \enspace\textperiodcentered\enspace\@date
  \end{minipage}\hfill
  \begin{minipage}[b]{0.18\linewidth}\raggedleft
  \ifx\pollis@series\@empty\else\pollislogo{7mm}\fi
  \ifx\pollis@contact\@empty\else\par\vspace{2pt}{\footnotesize\sffamily\color{soft}\pollis@contact}\fi
  \end{minipage}}
