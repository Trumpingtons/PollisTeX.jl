% The TufteNew style: the Tufte style (pollisstyle-tufte.cls) for books, with chapters. Everything the Tufte style
% sets is kept: the narrow column of text beside a wide margin, TeX Gyre Pagella, headings in italics, black with one
% dark red. It adds \chapter (and \chapter* for a chapter without a number), each from a new page, its number in small
% capitals above its title, as the Tufte style sets a part; sections are numbered within their chapter (2.1, 2.2...)
% and so are figures, tables, equations, algorithms and examples (Table 2.1). \part groups chapters, in a long book;
% \appendix letters the chapters after it (A, B...); in the back matter the chapters are unnumbered.
% Loaded by \documentclass[style=tuftenew]{pollis}.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{pollisstyle-tuftenew}[2026/12/19 The TufteNew style: the Tufte style with chapters]
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{pollisstyle-tufte}}
\ProcessOptions\relax
\LoadClass{pollisstyle-tufte}

% ---------------------------------------------------------------- chapters
\newcounter{chapter}
\providecommand{\chaptername}{Chapter}
\renewcommand{\thechapter}{\arabic{chapter}}
\counterwithin{section}{chapter}
\counterwithin{figure}{chapter}
\counterwithin{table}{chapter}
\counterwithin{equation}{chapter}
\AtEndPreamble{%
  \@ifundefined{c@algorithm}{}{\counterwithin{algorithm}{chapter}}%
  \@ifundefined{c@example}{}{\counterwithin{example}{chapter}}}
% The level of a chapter in the bookmarks of the PDF, between a part (-1) and a section (1)
\providecommand*{\toclevel@chapter}{0}
% \chapter{Title} is numbered unless the back matter (secnumdepth below 0) has begun; \chapter*{Title} never is and
% is not in the Contents
\newcommand{\chapter}{\@ifstar{\pollis@chapter\z@}{\pollis@chapter\@ne}}
\newcommand{\pollis@chapter}[2]{%
  \clearpage\phantomsection
  \ifnum#1=\@ne
    \ifnum\c@secnumdepth>\m@ne
      \refstepcounter{chapter}%
      \addcontentsline{toc}{chapter}{\texorpdfstring{\protect\numberline{\thechapter}#2}{\chaptername\space\thechapter: #2}}%
      {\color{accent}\pollis@caps{\chaptername\enspace\thechapter}}\par\vspace{4pt}%
    \else
      \addcontentsline{toc}{chapter}{#2}%
    \fi
  \fi
  {\raggedright\fontsize{22}{27}\selectfont\itshape #2\par}\vspace{14pt}%
  \@afterindentfalse\@afterheading}
% A part, in a long book, groups the chapters after it on a page of its own; the chapters go on being numbered
\renewcommand{\part}[1]{%
  \cleardoublepage\thispagestyle{plain}\refstepcounter{part}\phantomsection
  \addcontentsline{toc}{part}{\texorpdfstring{\protect\numberline{\thepart}#1}{\partname\space\thepart: #1}}%
  \vspace*{50mm}{\color{accent}\pollis@caps{\partname\enspace\thepart}}\par\vspace{4pt}
  {\raggedright\fontsize{26}{31}\selectfont\itshape #1\par}\clearpage}
% The Appendix: the chapters after it lettered A, B..., each called an appendix
\renewcommand{\appendix}{%
  \clearpage\setcounter{chapter}{0}\setcounter{section}{0}%
  \renewcommand{\thechapter}{\Alph{chapter}}\renewcommand{\chaptername}{\appendixname}}

% ---------------------------------------------------------------- the Contents
% Chapters with their numbers, in italics; sections and subsections below them, with room for 2.10 and 2.10.1
\titlecontents{chapter}[0pt]{\addvspace{6pt}\itshape}{\contentslabel{2em}}{}{\hspace{1em}{\upshape\color{soft}\contentspage}}[\addvspace{1pt}]
\titlecontents{section}[4.6em]{\addvspace{1pt}}{\contentslabel{2.6em}}{}{\hspace{1em}{\color{soft}\contentspage}}
\titlecontents{subsection}[7.8em]{\small}{\contentslabel{3.2em}}{}{\hspace{1em}{\color{soft}\contentspage}}
\titlecontents{figure}[2.6em]{\small}{\contentslabel{2.6em}}{}{\hspace{1em}{\color{soft}\contentspage}}
\titlecontents{table}[2.6em]{\small}{\contentslabel{2.6em}}{}{\hspace{1em}{\color{soft}\contentspage}}
