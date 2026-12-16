% The classic style: the look of the classic LaTeX textbook. Latin Modern, the Computer Modern of Donald Knuth, for
% text and mathematics, on one centred column; numbered headings in bold; a running head with the section and the
% page above a thin rule; notes as footnotes; captions below figures and tables; algorithms between rules and examples
% that end with a square; black, with links in dark blue. Loaded by \documentclass[style=classic]{pollis}.
%
% It knows the commands of every style of PollisTeX (pollisstyle-pollis.cls lists them). In this style \sidenote is a
% footnote and \marginnote an unnumbered one, marginfigure and margintable are set in the text, 45 mm wide, their
% captions beside them, and fullwidth spans the text.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{pollisstyle-classic}[2026/12/17 The classic style]
\def\pollis@paper{a4paper}
\DeclareOption{a4paper}{\def\pollis@paper{a4paper}}
\DeclareOption{letterpaper}{\def\pollis@paper{letterpaper}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[10pt]{article}

\RequirePackage[\pollis@paper,textwidth=140mm,hcentering,top=27mm,bottom=30mm,headsep=8mm,footskip=12mm]{geometry}
\RequirePackage{amsmath}
\RequirePackage{fontspec}
\RequirePackage{unicode-math}
\setmathfont{latinmodern-math.otf}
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
\RequirePackage[font=small,labelfont=bf,labelsep=colon]{caption}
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
% Black and a grey, and a dark blue for links; the colours a document of the Pollis style names are given here too,
% so that it compiles in this style unchanged
\definecolor{ink}{HTML}{000000}
\definecolor{soft}{HTML}{555555}
\definecolor{accent}{HTML}{1F3F7A}
\definecolor{shade}{HTML}{EFEFEF}
\colorlet{navy}{ink}
\colorlet{pblue}{accent}
\colorlet{deepamber}{ink}
\colorlet{amber}{soft}
\colorlet{pale}{shade}
\definecolor{agree}{HTML}{2E6B3F}
\definecolor{differ}{HTML}{9A2B2B}
\definecolor{logonavy}{HTML}{173D63}
\definecolor{logodark}{HTML}{C98A1E}
\definecolor{logoamber}{HTML}{F2B446}
\definecolor{logocream}{HTML}{FEEFD2}

\setlength{\parindent}{1.5em}
\setlength{\parskip}{0pt}
\setlist{itemsep=1pt,topsep=4pt}
\renewcommand{\arraystretch}{1.12}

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

% The running head: the section, in slanted capitals and small capitals, and the page, above a thin rule; the first
% page has its number at the foot
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0.4pt}
\renewcommand{\sectionmark}[1]{\markright{\ifnum\c@secnumdepth>\z@\thesection.\enspace\fi #1}}
\fancyhead[L]{\small\slshape\rightmark}
\fancyhead[R]{\small\thepage}
\fancypagestyle{plain}{\fancyhf{}\renewcommand{\headrulewidth}{0pt}\fancyfoot[C]{\small\thepage}}

% The top of the first page, centred: in a series, the logo, Pollis and the series; the topic in small capitals; the
% title, the line below it in italics, the author and the date
\renewcommand{\maketitle}{%
  \thispagestyle{plain}%
  \hypersetup{pdftitle={\@title}}%
  \begin{center}
  \ifx\pollis@series\@empty\else
    \pollislogo{5mm}\enspace{\small\scshape Pollis\enspace\pollis@series}\par\vspace{8mm}
  \fi
  \ifx\pollis@kicker\@empty\else{\scshape\MakeLowercase{\pollis@kicker}}\par\vspace{3mm}\fi
  {\LARGE\@title\par}\vspace{3mm}
  \ifx\pollis@subtitle\@empty\else{\large\itshape\pollis@subtitle\par}\vspace{4mm}\fi
  {\large\@author\par}\vspace{1.5mm}
  {\large\@date\par}
  \end{center}
  \vspace{6mm}}

% Key facts below the title, as an abstract is set: a narrower block in a smaller size, each fact a paragraph with its
% label in bold: \begin{factsheet} \fact{Purpose}{...} \end{factsheet}
\newcommand{\fact}[2]{\par\noindent\textbf{#1.}\enspace #2}
\newenvironment{factsheet}{%
  \par\begin{list}{}{\setlength{\leftmargin}{2.5em}\setlength{\rightmargin}{2.5em}\setlength{\topsep}{0pt}}\item\relax
  \small\setlength{\parskip}{2pt}}
  {\end{list}\par\bigskip}

% ---------------------------------------------------------------- headings
% Parts (Part I, II..., in the running text, centred), sections (1, 2...), subsections (1.1...) in bold, run-in subsubsections; the Appendix; the
% back matter, its sections unnumbered, in the running text
\setcounter{secnumdepth}{2}
\setcounter{tocdepth}{2}
\titleformat{\section}{\Large\bfseries}{\thesection}{1em}{}
\titleformat{\subsection}{\large\bfseries}{\thesubsection}{1em}{}
\titleformat{\subsubsection}[runin]{\normalsize\bfseries}{}{0pt}{}[.]
\titlespacing*{\section}{0pt}{3.5ex plus 1ex minus .2ex}{2.3ex plus .2ex}
\titlespacing*{\subsection}{0pt}{3.25ex plus 1ex minus .2ex}{1.5ex plus .2ex}
\titlespacing*{\subsubsection}{0pt}{2ex plus .5ex minus .2ex}{1em}
\renewcommand{\thepart}{\Roman{part}}
\renewcommand{\part}[1]{%
  \par\addvspace{8mm}\refstepcounter{part}%
  {\centering\phantomsection{\Large\bfseries\partname\ \thepart}\par\nobreak\vspace{3mm}{\huge\bfseries #1\par}}%
  \addcontentsline{toc}{part}{\texorpdfstring{\partname\ \thepart\quad #1}{\partname\space\thepart: #1}}%
  \nobreak\vspace{8mm}\@afterheading}
\let\pollis@appendix\appendix
\renewcommand{\appendix}{%
  \par\addvspace{8mm}\pollis@appendix
  {\centering\phantomsection\huge\bfseries\appendixname\par}\addcontentsline{toc}{part}{\appendixname}%
  \nobreak\vspace{8mm}\@afterheading}
\newcommand{\backmatter}{\par\addtocontents{toc}{\protect\addvspace{10pt}}\setcounter{secnumdepth}{-1}}
\newcommand{\mainmatter}{\clearpage\ifodd\value{page}\else\thispagestyle{empty}\null\clearpage\fi}

% ---------------------------------------------------------------- notes, which this style sets as footnotes, and
% figures and tables for the margin, which it sets in the text, where they are written, 45 mm wide, their captions
% beside them
\newcommand{\sidenote}[1]{\footnote{#1}}
\newcommand{\marginnote}[2][]{\begingroup\renewcommand{\thefootnote}{}\footnotetext{#2}\endgroup}
\newsavebox{\pollis@marginbox}
\newcommand{\pollis@sidecaption}[2][]{%
  \refstepcounter{\@captype}%
  \protected@xdef\pollis@caption{{\protect\bfseries\csname\@captype name\endcsname~\csname the\@captype\endcsname:}\enspace\unexpanded{#2}}%
  \addcontentsline{\csname ext@\@captype\endcsname}{\@captype}{\protect\numberline{\csname the\@captype\endcsname}{#2}}}
\newcommand{\pollis@marginbegin}[1]{%
  \par\medskip\begingroup\def\@captype{#1}\gdef\pollis@caption{}\let\caption\pollis@sidecaption
  \begin{lrbox}{\pollis@marginbox}\begin{minipage}[t]{45mm}\vspace{0pt}\centering}
\newcommand{\pollis@marginend}{%
  \end{minipage}\end{lrbox}%
  \noindent\usebox{\pollis@marginbox}\hspace{6mm}%
  \begin{minipage}[t]{\dimexpr\linewidth-51mm\relax}\vspace{0pt}\small\pollis@caption\end{minipage}\par
  \endgroup\medskip}
\newenvironment{marginfigure}[1][]{\pollis@marginbegin{figure}}{\pollis@marginend}
\newenvironment{margintable}[1][]{\pollis@marginbegin{table}}{\pollis@marginend}
\newenvironment{fullwidth}{}{}
% Figures and tables centred, as in every style
\g@addto@macro\@floatboxreset{\centering}

% ---------------------------------------------------------------- in the text
\newcommand{\gt}{\,›\,}
\newcommand{\menupath}[1]{\textsf{#1}}
\newcommand{\fn}[1]{\texttt{#1}}
\newcommand{\package}[2]{\href{#2}{\fn{#1.jl}}}
% The list of references, as \bibliography{file} sets it in the citation style chosen: small, its entries hanging;
% citations and links to the web in dark blue
\newcommand{\pollis@bibsetup}{%
  \renewcommand{\bibfont}{\small}\setlength{\bibsep}{2pt}\setlength{\bibhang}{1.5em}%
  \hypersetup{colorlinks, linkcolor=., urlcolor=accent, citecolor=accent, filecolor=accent}}
\newcommand{\nmcite}[2]{\hyperlink{ref:#1}{\color{accent}#2}}
\newcommand{\nmref}[2]{\raisebox{1.1em}[0pt][0pt]{\hypertarget{ref:#1}{}}#2\par}
\newcommand{\nmdoi}[1]{\href{https://doi.org/#1}{\color{accent}doi:#1}}

% Boxes: pbox, framed by a thin rule; nbox, shaded
\newtcolorbox{pbox}[2][]{enhanced, colback=white, colframe=ink, boxrule=0.4pt, sharp corners,
  left=7pt, right=7pt, top=5pt, bottom=5pt, fontupper=\small,
  before upper={{\bfseries #2}\par\smallskip}, #1}
\newtcolorbox{nbox}[2][]{enhanced, colback=shade, colframe=shade, boxrule=0pt, sharp corners,
  left=7pt, right=7pt, top=5pt, bottom=5pt, fontupper=\small,
  before upper={{\bfseries #2}\par\smallskip}, #1}

% An algorithm between rules, its caption at its head, as algorithm2e sets a ruled algorithm; an example set as a
% theorem is, its caption in italics, ending with a square: \begin{algorithm}{Gradient descent.} ... \end{algorithm}.
% A document that defines an algorithm or an example of its own keeps it.
% The algorithm is kept on one page, as a box.
\newsavebox{\pollis@algorithmbox}
\newenvironment{pollis@algorithm}[1]{%
  \par\addvspace{\medskipamount}\refstepcounter{algorithm}%
  \begin{lrbox}{\pollis@algorithmbox}\begin{minipage}{\linewidth}%
  \hrule height 0.8pt\relax\vspace{3pt}%
  \noindent{\bfseries Algorithm \thealgorithm:}\enspace #1\par\vspace{3pt}%
  \hrule height 0.4pt\relax\vspace{2pt}\small}
  {\par\vspace{2pt}\hrule height 0.8pt\relax\end{minipage}\end{lrbox}%
  \noindent\usebox{\pollis@algorithmbox}\par\addvspace{\medskipamount}}
\newenvironment{pollis@example}[1]{%
  \par\addvspace{\medskipamount}\refstepcounter{example}%
  \noindent{\bfseries Example \theexample.}\enspace{\itshape #1}\enspace\ignorespaces}
  {\ifhmode\unskip\nobreak\hfill\nobreak\pollis@square\fi\par\addvspace{\medskipamount}}
\newcommand{\pollis@square}{{\setlength{\fboxsep}{0pt}\setlength{\fboxrule}{0.4pt}\fbox{\rule{0pt}{0.55em}\hspace{0.55em}}}}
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
  \begin{minipage}[b]{0.8\linewidth}\footnotesize\color{soft}\setlength{\parindent}{0pt}%
  \ifx\pollis@credit\@empty\else\pollis@credit\par\fi
  \textcopyright\ \@author
  \ifx\pollis@license\@empty\else\enspace\textperiodcentered\enspace Licensed under \pollis@license\fi
  \enspace\textperiodcentered\enspace\@date
  \end{minipage}\hfill
  \begin{minipage}[b]{0.18\linewidth}\raggedleft
  \ifx\pollis@series\@empty\else\pollislogo{8mm}\fi
  \ifx\pollis@contact\@empty\else\par\vspace{2pt}{\footnotesize\color{soft}\pollis@contact}\fi
  \end{minipage}}
