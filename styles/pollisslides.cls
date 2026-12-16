% Pollis slides: \documentclass[style=NAME]{pollisslides} sets beamer slides, 16:9, in one of the styles of PollisTeX,
% so that a deck matches a report of the same style: each style's slides are a theme of their own,
% pollisslides-NAME.sty, in this folder (PollisTeX.styles() lists the styles). citations=NAME chooses how citations
% and references look, and algorithms=NAME how algorithms look, as in \documentclass{pollis} (PollisTeX.citations()
% and PollisTeX.algorithms() list them).
%
% Before the first frame: \title, \subtitle, \author, \date, and \kicker (the topic, above the title), \series (a
% series of Pollis: the Pollis logo and name then head the title frame), \license, \credit and \contact. Frames as in
% beamer: \begin{frame}{Title} ... \end{frame}; \framesubtitle{Step 3} is set above the frame's title, as a kicker.
% \partframe{Name} is a frame that opens a part of the deck. In a frame: the codebox (a box for code, around a
% Verbatim, in a fragile frame), \menupath and \gt, \fn, \package, \ok and \no, \nmcite, \nmref and \nmdoi; a frame of
% references holds \bibliography{file}. Other options go to beamer: \documentclass[style=tufte, 10pt]{pollisslides}.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{pollisslides}[2026/12/16 Pollis slides, in the style chosen by style=NAME]
\RequirePackage{kvoptions}
\SetupKeyvalOptions{family=pollis, prefix=pollis@}
\DeclareStringOption[pollis]{style}
\DeclareStringOption[pollis]{citations}
\DeclareStringOption[pollis]{algorithms}
\def\pollis@options{}
\DeclareDefaultOption{\edef\pollis@options{\pollis@options,\CurrentOption}}
\ProcessKeyvalOptions*
\edef\pollis@load{\noexpand\LoadClass[aspectratio=169,t\pollis@options]{beamer}}
\pollis@load

\usefonttheme{professionalfonts}
\setbeamertemplate{navigation symbols}{}
\setlength{\parskip}{3pt}
\RequirePackage{iftex}
\RequirePackage{amsmath}
\RequirePackage{fontspec}
\RequirePackage{tikz}
\RequirePackage[most]{tcolorbox}
\RequirePackage{fancyvrb}
\RequirePackage{array,tabularx,booktabs}
\RequirePackage{fontawesome5}
\RequirePackage{etoolbox}

% Code keeps Latin Modern Mono, all but its caret, which is flat: the caret of Inconsolata, in Latin Modern Mono's width,
% wherever a ^ is typeset in the typewriter font; math and other fonts keep theirs. XeTeX (Tectonic) only.
\ifdefined\XeTeXinterchartoks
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

% ---------------------------------------------------------------- colours every theme has, which it sets again
\definecolor{ink}{HTML}{2A2F36}
\definecolor{soft}{HTML}{5E6773}
\definecolor{accent}{HTML}{1C3A5E}
\definecolor{shade}{HTML}{EEF3F9}
\definecolor{agree}{HTML}{2F7D4F}
\definecolor{differ}{HTML}{B23B3B}
\definecolor{logonavy}{HTML}{173D63}
\definecolor{logodark}{HTML}{C98A1E}
\definecolor{logoamber}{HTML}{F2B446}
\definecolor{logocream}{HTML}{FEEFD2}

% ---------------------------------------------------------------- what the deck says about itself
\def\pollis@kicker{}
\def\pollis@series{}
\def\pollis@license{}
\def\pollis@credit{}
\def\pollis@contact{}
\newcommand{\kicker}[1]{\def\pollis@kicker{#1}}
\newcommand{\series}[1]{\def\pollis@series{#1}}
\newcommand{\license}[1]{\def\pollis@license{#1}}
\newcommand{\credit}[1]{\def\pollis@credit{#1}}
\newcommand{\contact}[1]{\def\pollis@contact{#1}}
% Whether what #1 typesets is empty: the title page's author, subtitle or date may be
\newcommand{\pollis@ifset}[2]{\setbox\z@\hbox{#1}\ifdim\wd\z@>\z@ #2\fi}
% Whether the frame has a subtitle, which the themes set above its title
\newcommand{\pollis@ifsubtitle}[1]{\ifx\insertframesubtitle\@empty\else#1\fi}

% The Pollis logo, redrawn so it prints sharply at any size
\newcommand{\pollislogo}[1]{%
  \begin{tikzpicture}[x=#1/512,y=-#1/512,baseline=(current bounding box.center)]
    \fill[logonavy] (0,0) rectangle (512,512);
    \fill[logodark] (36,422) -- (104,256) -- (172,422) -- cycle;
    \fill[logoamber] (104,422) -- (203,180) -- (302,422) -- cycle;
    \fill[logocream] (203,422) -- (339,89) -- (476,422) -- cycle;
  \end{tikzpicture}}

% A frame that opens a part of the deck: \partframe{Datasets}; the themes set it as their part page
\newcommand{\partframe}[1]{\part{#1}\begin{frame}[plain,c]\partpage\end{frame}}

% A frame that goes on over several frames: its title the same, "continued" beside it from the second
\setbeamertemplate{frametitle continuation}{\ifnum\insertcontinuationcount>1\relax\pollis@continued\fi}
\newcommand{\pollis@continued}{\enspace{\usebeamerfont{framesubtitle}\color{soft}(continued)}}

% ---------------------------------------------------------------- in a frame
\newcommand{\gt}{\,{\usebeamercolor[fg]{alerted text}\bfseries ›}\,}
\newcommand{\menupath}[1]{{\bfseries\usebeamercolor[fg]{structure}#1}}
\newcommand{\fn}[1]{\texttt{#1}}
\newcommand{\package}[2]{\href{#2}{\fn{#1.jl}}}
\newcommand{\ok}{{\color{agree}\faCheck}}
\newcommand{\no}{{\color{differ}\faTimes}}
\newcommand{\nmcite}[2]{\hyperlink{ref:#1}{\color{accent}#2}}
\newcommand{\nmref}[2]{\raisebox{1.1em}[0pt][0pt]{\hypertarget{ref:#1}{}}#2\par}
\newcommand{\nmdoi}[1]{\href{https://doi.org/#1}{\color{accent}doi:#1}}

% Code: Verbatim, its lines as they are written (a line too long for the frame runs past its edge); the codebox,
% around it, as each theme sets `pollis code'
\fvset{fontsize=\footnotesize}
\tcbset{pollis code/.style={enhanced, colback=shade, colframe=shade, boxrule=0pt, sharp corners, left=5pt, right=5pt,
  top=3pt, bottom=3pt}}
\newtcolorbox{codebox}[1][]{pollis code, #1}

% ---------------------------------------------------------------- the theme of the style
\IfFileExists{pollisslides-\pollis@style.sty}{}{%
  \ClassError{pollisslides}{There is no style `\pollis@style'}{PollisTeX.styles() lists the styles; style=pollis is used.}%
  \def\pollis@style{pollis}}
\RequirePackage{pollisslides-\pollis@style}

% ---------------------------------------------------------------- citations, as in \documentclass{pollis}; the list of
% references goes in a frame of its own, with no heading, set as the theme says in \pollis@bibsetup
\RequirePackage{natbib}
\IfFileExists{pollisbib-\pollis@citations.tex}{}{%
  \ClassError{pollisslides}{There is no citation style `\pollis@citations'}{PollisTeX.citations() lists the citation
    styles; citations=pollis is used.}%
  \def\pollis@citations{pollis}}
\input{pollisbib-\pollis@citations.tex}
\renewcommand{\bibsection}{}
\setbeamertemplate{bibliography item}{}
\renewcommand{\bibfont}{\scriptsize\raggedright}
\setlength{\bibsep}{2pt}
\setlength{\bibhang}{1.5em}
\ifdefined\pollis@bibsetup\pollis@bibsetup\fi
% The algorithm style, as in \documentclass{pollis}
\input{pollisalg.tex}
