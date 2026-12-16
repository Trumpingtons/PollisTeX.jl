% Pollis documents: \documentclass[style=NAME]{pollis} typesets a document in one of the styles of PollisTeX, each a
% class of its own, pollisstyle-NAME.cls, in this folder (PollisTeX.styles() lists them; styles.toml describes them).
% A document written with the commands every style has (\title, \subtitle, \kicker, \series, \author, \date,
% \license, \credit, \contact, \maketitle, the factsheet, \part, \section, \appendix, \backmatter, \makecredit,
% \sidenote, \marginnote, marginfigure, margintable, fullwidth, algorithm, example and the boxes) changes its look by
% changing its style alone. citations=NAME chooses how citations and references look (PollisTeX.citations() lists
% them; citations.toml describes them): \citet{key} and \citep{key} cite, \bibliography{file} lists the references.
% algorithms=NAME chooses how algorithms look (PollisTeX.algorithms() lists them; algorithms.toml describes them), each
% written with the commands of algpseudocode. Other options go to the style:
% \documentclass[style=pollis, citations=jf, algorithms=clrs, 11pt, letterpaper]{pollis}.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{pollis}[2026/12/16 Pollis documents, in the style chosen by style=NAME]
\RequirePackage{kvoptions}
\SetupKeyvalOptions{family=pollis, prefix=pollis@}
\DeclareStringOption[pollis]{style}
\DeclareStringOption[pollis]{citations}
\DeclareStringOption[pollis]{algorithms}
\def\pollis@options{}
\DeclareDefaultOption{\edef\pollis@options{\pollis@options,\CurrentOption}}
\ProcessKeyvalOptions*
\IfFileExists{pollisstyle-\pollis@style.cls}{}{%
  \ClassError{pollis}{There is no style `\pollis@style'}{PollisTeX.styles() lists the styles; style=pollis is used.}%
  \def\pollis@style{pollis}}
\edef\pollis@load{\noexpand\LoadClass[\pollis@options]{pollisstyle-\pollis@style}}
\pollis@load
% The citation style: natbib, set as pollisbib-NAME.tex says, with the BibTeX style pollisbib-NAME.bst; the style of
% the document then sets the list of references (its font, spacing and links) in \pollis@bibsetup
\RequirePackage{natbib}
\IfFileExists{pollisbib-\pollis@citations.tex}{}{%
  \ClassError{pollis}{There is no citation style `\pollis@citations'}{PollisTeX.citations() lists the citation styles;
    citations=pollis is used.}%
  \def\pollis@citations{pollis}}
\input{pollisbib-\pollis@citations.tex}
\renewcommand{\bibsection}{\section*{\refname}\addcontentsline{toc}{section}{\refname}}
\ifdefined\pollis@bibsetup\pollis@bibsetup\fi
% The algorithm style: algpseudocode, set as pollisalg-NAME.tex says
\input{pollisalg.tex}
