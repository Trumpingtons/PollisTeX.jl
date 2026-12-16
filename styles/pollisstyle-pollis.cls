% The Pollis style: the look of the Pollis vignettes. Source Sans Pro on one column of A4, headings in navy with
% amber numbers, boxes in pale blue, a footer with the series and the page. Loaded by \documentclass{pollis}.
%
% Before \maketitle: \title, \subtitle (a line below the title), \kicker (the topic, in capitals above it), \series
% (a series of Pollis, such as Domain Packages: the Pollis logo and name then head the page), \author, \date,
% \license, \credit (a sentence above the copyright line) and \contact. In the text: the factsheet (key facts, each
% \fact{Label}{Text}), \part (from a new page), \section, \subsection, \subsubsection (a run-in heading),
% \appendix, \backmatter (unnumbered sections, such as the References), \mainmatter (the text from an odd page),
% \makecredit (the credit, copyright and licence at the foot of the last page), \sidenote and \marginnote (footnotes,
% in this style), marginfigure and margintable (figures and tables in the text, in this style), fullwidth (the whole
% width), the boxes pbox and nbox, algorithm and example (each with its caption), the valuetable, \menupath and \gt,
% \fn, \package, \ok and \no.
% Citations, until PollisTeX has citation styles: \nmcite{key}{Text} links to \nmref{key}{Entry}; \nmdoi{doi}.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{pollisstyle-pollis}[2026/12/16 The Pollis style]
\def\pollis@paper{a4paper}
\DeclareOption{a4paper}{\def\pollis@paper{a4paper}}
\DeclareOption{letterpaper}{\def\pollis@paper{letterpaper}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[10pt]{article}

\RequirePackage[\pollis@paper,left=18mm,right=18mm,top=15mm,bottom=17mm,footskip=8mm]{geometry}
\RequirePackage{iftex}
\ifPDFTeX\RequirePackage[T1]{fontenc}\fi
\RequirePackage[default,semibold]{sourcesanspro}
\RequirePackage{textcomp}
\RequirePackage[italic]{mathastext}
\RequirePackage{amsmath}
\RequirePackage{microtype}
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
\RequirePackage{etoolbox}
\RequirePackage[hidelinks]{hyperref}

% Code keeps Latin Modern Mono, all but its caret, which is flat: the caret of Inconsolata, in Latin Modern Mono's width,
% wherever a ^ is typeset in the typewriter font (code blocks, \texttt, \verb); math and other fonts keep theirs.
% XeTeX (Tectonic) only.
\ifdefined\XeTeXinterchartoks
\RequirePackage{fontspec}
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
\fi

% ---------------------------------------------------------------- colours
\definecolor{navy}{HTML}{1C3A5E}
\definecolor{pblue}{HTML}{3B78B5}
\definecolor{amber}{HTML}{F2B33D}
\definecolor{deepamber}{HTML}{D9902A}
\definecolor{pale}{HTML}{EEF3F9}
\definecolor{ink}{HTML}{2A2F36}
\definecolor{logonavy}{HTML}{173D63}
\definecolor{logodark}{HTML}{C98A1E}
\definecolor{logoamber}{HTML}{F2B446}
\definecolor{logocream}{HTML}{FEEFD2}
\definecolor{soft}{HTML}{5E6773}
\definecolor{agree}{HTML}{2F7D4F}
\definecolor{differ}{HTML}{B23B3B}
\AtBeginDocument{\color{ink}}

\setlength{\parindent}{0pt}
\setlength{\parskip}{4pt}
\setlist{nosep,leftmargin=*,itemsep=2pt}
\renewcommand{\arraystretch}{1.15}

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

% The footer: Pollis, the series and the topic on the left (the topic alone outside a series), the page on the right
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0pt}
\fancyfoot[L]{\footnotesize\color{soft}%
  \ifx\pollis@series\@empty\pollis@kicker\else
    \textbf{Pollis}\enspace\pollis@series\ifx\pollis@kicker\@empty\else\enspace\textperiodcentered\enspace\pollis@kicker\fi
  \fi}
\fancyfoot[R]{\footnotesize\color{soft}\thepage}

% The top of the first page: in a series, the logo and the series, the topic on the right; else the topic alone;
% then the title and the line below it
\renewcommand{\maketitle}{%
  \thispagestyle{fancy}%
  \hypersetup{pdftitle={\@title}}%
  \ifx\pollis@series\@empty
    \ifx\pollis@kicker\@empty\else{\color{deepamber}\small\bfseries\MakeUppercase{\pollis@kicker}}\par\vspace{5mm}\fi
  \else
    \begin{minipage}[c]{13mm}\pollislogo{11mm}\end{minipage}%
    \begin{minipage}[c]{\dimexpr\linewidth-13mm\relax}
      {\color{navy}\Large\bfseries Pollis}\enspace{\color{soft}\pollis@series}\hfill
      {\color{deepamber}\small\bfseries\MakeUppercase{\pollis@kicker}}
    \end{minipage}\par\vspace{7mm}
  \fi
  {\raggedright\color{navy}\fontsize{22}{26}\selectfont\bfseries\@title\par}\vspace{4pt}
  \ifx\pollis@subtitle\@empty\else{\color{soft}\large\pollis@subtitle}\par\fi
  \vspace{5mm}}

% Key facts below the title: \begin{factsheet} \fact{Purpose}{...} \fact{Package}{...} \end{factsheet}
\newcommand{\fact}[2]{#1 & #2\\}
\newenvironment{factsheet}{%
  \par\begin{tcolorbox}[enhanced, colback=pale, colframe=pale, boxrule=0pt, sharp corners,
    left=7pt, right=7pt, top=5pt, bottom=5pt, fontupper=\small]%
  \begin{tabular}{@{}>{\leavevmode\bfseries\color{navy}}p{27mm}>{\leavevmode}p{\dimexpr\linewidth-27mm-2\tabcolsep\relax}@{}}}
  {\end{tabular}\end{tcolorbox}}

% ---------------------------------------------------------------- headings
% Parts (I, II..., each from a new page), sections (1, 2...), subsections (1.1, 1.2...) and run-in subsubsections;
% the Appendix, its sections lettered A, B...; the back matter, its sections unnumbered, in the Contents.
\setcounter{secnumdepth}{2}
\setcounter{tocdepth}{2}
\titleformat{\section}{\color{navy}\large\bfseries}{\color{deepamber}\thesection}{0.6em}{}
\titleformat{\subsection}{\color{navy}\normalsize\bfseries}{\color{deepamber}\thesubsection}{0.5em}{}
\titleformat{\subsubsection}[runin]{\color{navy}\normalsize\bfseries}{}{0pt}{}[.]
\titlespacing*{\section}{0pt}{12pt}{4pt}
\titlespacing*{\subsection}{0pt}{8pt}{2pt}
\titlespacing*{\subsubsection}{0pt}{6pt}{0.5em}
\renewcommand{\thepart}{\Roman{part}}
\newcommand{\pollis@parttoc}[2]{{\color{deepamber}\MakeUppercase{\partname}~#1}\quad #2}
\renewcommand{\part}[1]{%
  \clearpage\refstepcounter{part}\phantomsection
  \addcontentsline{toc}{part}{\texorpdfstring{\protect\pollis@parttoc{\thepart}{#1}}{\partname\space\thepart: #1}}%
  {\color{deepamber}\normalsize\bfseries\MakeUppercase{\partname}\enspace\thepart}\par\vspace{3pt}
  {\color{navy}\fontsize{20}{24}\selectfont\bfseries #1}\par\vspace{4pt}
  {\color{amber}\rule{\linewidth}{1.2pt}}\par\vspace{10pt}}
\let\pollis@appendix\appendix
\renewcommand{\appendix}{%
  \clearpage\pollis@appendix\phantomsection
  \addcontentsline{toc}{part}{\texorpdfstring{{\protect\color{deepamber}\protect\MakeUppercase{\appendixname}}}{\appendixname}}%
  {\color{navy}\fontsize{20}{24}\selectfont\bfseries\appendixname}\par\vspace{4pt}
  {\color{amber}\rule{\linewidth}{1.2pt}}\par\vspace{10pt}}
\newcommand{\backmatter}{\clearpage\addtocontents{toc}{\protect\addvspace{12pt}}\setcounter{secnumdepth}{-1}}
\newcommand{\mainmatter}{\clearpage\ifodd\value{page}\else\thispagestyle{empty}\null\clearpage\fi}
% The Contents: parts in the colours of their headings; room for subsection numbers such as 17.10
\titlecontents{part}[0pt]{\addvspace{12pt}\color{navy}\bfseries}{}{}{\hfill\contentspage}[\addvspace{2pt}]
\renewcommand*{\l@subsection}{\@dottedtocline{2}{1.5em}{2.8em}}

% ---------------------------------------------------------------- notes in the margin, which this style sets as footnotes,
% and figures and tables for the margin, which it sets in the text, where they are written, 45 mm wide, their captions
% beside them
\newcommand{\sidenote}[1]{\footnote{#1}}
\newcommand{\marginnote}[1]{\begingroup\renewcommand{\thefootnote}{}\footnotetext{#1}\endgroup}
% A figure or a table for the margin is set in the text where it is written, 45 mm wide, its caption beside it
\newsavebox{\pollis@marginbox}
\newcommand{\pollis@sidecaption}[2][]{%
  \refstepcounter{\@captype}%
  \protected@xdef\pollis@caption{{\protect\color{navy}\protect\bfseries\csname\@captype name\endcsname~\csname the\@captype\endcsname.}\enspace\unexpanded{#2}}%
  \addcontentsline{\csname ext@\@captype\endcsname}{\@captype}{\protect\numberline{\csname the\@captype\endcsname}{#2}}}
\newcommand{\pollis@marginbegin}[1]{%
  \par\medskip\begingroup\def\@captype{#1}\gdef\pollis@caption{}\let\caption\pollis@sidecaption
  \begin{lrbox}{\pollis@marginbox}\begin{minipage}[t]{45mm}\vspace{0pt}\centering}
\newcommand{\pollis@marginend}{%
  \end{minipage}\end{lrbox}%
  \noindent\usebox{\pollis@marginbox}\hspace{6mm}%
  \begin{minipage}[t]{\dimexpr\linewidth-51mm\relax}\vspace{0pt}\small\raggedright\color{soft}\pollis@caption\end{minipage}\par
  \endgroup\medskip}
\newenvironment{marginfigure}[1][]{\pollis@marginbegin{figure}}{\pollis@marginend}
\newenvironment{margintable}[1][]{\pollis@marginbegin{table}}{\pollis@marginend}

% ---------------------------------------------------------------- in the text
\newcommand{\gt}{\,{\color{deepamber}\bfseries ›}\,}
\newcommand{\menupath}[1]{{\bfseries\color{navy}#1}}
\newcommand{\fn}[1]{\texttt{\small #1}}
% A Julia package: its name and a link
\newcommand{\package}[2]{\href{#2}{\fn{#1.jl}}}
% The list of references, as \bibliography{file} sets it in the citation style chosen: small, ragged, its entries
% hanging; citations in the text in blue, as are the links of the entries
\newcommand{\pollis@bibsetup}{%
  \renewcommand{\bibfont}{\footnotesize\raggedright}\setlength{\bibsep}{1pt}\setlength{\bibhang}{1.5em}%
  \hypersetup{colorlinks, linkcolor=., urlcolor=., citecolor=pblue, filecolor=.}}
% Citations written by hand: \nmcite{key}{Breiman (2001)} links to the entry \nmref{key}{...} in the References
\newcommand{\nmcite}[2]{\hyperlink{ref:#1}{\color{pblue}#2}}
\newcommand{\nmref}[2]{\raisebox{1.1em}[0pt][0pt]{\hypertarget{ref:#1}{}}#2\par}
\newcommand{\nmdoi}[1]{\href{https://doi.org/#1}{\color{pblue}doi:#1}}

% Boxes: pbox, pale with an amber rule; nbox, navy
\newtcolorbox{pbox}[2][]{enhanced, colback=pale, colframe=amber, boxrule=0pt,
  leftrule=3pt, sharp corners, left=7pt, right=7pt, top=6pt, bottom=6pt,
  fontupper=\small\raggedright, before upper={{\color{navy}\normalsize\bfseries #2}\par\smallskip}, #1}
\newtcolorbox{nbox}[2][]{enhanced, colback=navy, colframe=navy, boxrule=0pt,
  sharp corners, left=8pt, right=8pt, top=7pt, bottom=7pt, coltext=white,
  fontupper=\small\raggedright, before upper={{\color{amber}\normalsize\bfseries #2}\par\smallskip}, #1}

% An algorithm (its code, in pale blue) and an example (an amber rule on its left), each numbered, its caption above it:
% \begin{algorithm}{Gradient descent.} ... \end{algorithm}. A document that defines an algorithm or an example of its
% own keeps it. fullwidth spans the text, which this style sets in one wide column.
\newenvironment{pollis@algorithm}[1]{%
  \par\refstepcounter{algorithm}%
  \begin{tcolorbox}[enhanced, colback=pale, colframe=pale, boxrule=0pt, sharp corners, left=7pt, right=7pt,
    top=5pt, bottom=5pt, fontupper=\small,
    before upper={{\color{navy}\bfseries Algorithm \thealgorithm.}\enspace{\color{soft}#1}\par\smallskip}]}
  {\end{tcolorbox}}
\newenvironment{pollis@example}[1]{%
  \par\refstepcounter{example}%
  \begin{tcolorbox}[enhanced, colback=white, colframe=amber, boxrule=0pt, leftrule=3pt, sharp corners, left=7pt,
    right=0pt, top=4pt, bottom=4pt, fontupper=\small,
    before upper={{\color{navy}\bfseries Example \theexample.}\enspace{\color{soft}#1}\par\smallskip}]}
  {\end{tcolorbox}}
\AtEndPreamble{%
  \@ifundefined{algorithm}{\newcounter{algorithm}\let\algorithm\pollis@algorithm\let\endalgorithm\endpollis@algorithm}{}%
  \@ifundefined{example}{\newcounter{example}\let\example\pollis@example\let\endexample\endpollis@example}{}}
\newenvironment{fullwidth}{}{}
% Figures and tables centred, as in every style
\g@addto@macro\@floatboxreset{\centering}

% Value tables: published beside Julia
\newenvironment{valuetable}[1]{%
  \par\small\tabularx{\linewidth}{#1}\toprule}{\bottomrule\endtabularx\par}
\newcommand{\ok}{{\color{agree}\faCheck}}
\newcommand{\no}{{\color{differ}\faTimes}}

% The foot of the last page: the credit, the copyright and licence, the date; in a series, the logo
\newcommand{\makecredit}{%
  \par\vfill
  \begin{minipage}[b]{0.78\linewidth}\footnotesize\color{soft}
  \ifx\pollis@credit\@empty\else\pollis@credit\par\fi
  \textcopyright\ \@author
  \ifx\pollis@license\@empty\else\enspace\textperiodcentered\enspace Licensed under \pollis@license\fi
  \enspace\textperiodcentered\enspace\@date
  \end{minipage}\hfill
  \begin{minipage}[b]{0.18\linewidth}\raggedleft
  \ifx\pollis@series\@empty\else\pollislogo{9mm}\fi
  \ifx\pollis@contact\@empty\else\par\vspace{2pt}{\footnotesize\pollis@contact}\fi
  \end{minipage}}
