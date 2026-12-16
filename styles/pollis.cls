% Pollis documents: \documentclass[style=NAME]{pollis} typesets a document in one of the styles of PollisTeX, each a
% class of its own, pollisstyle-NAME.cls, in this folder (PollisTeX.styles() lists them; styles.toml describes them).
% A document written with the commands every style has (\title, \subtitle, \kicker, \series, \author, \date,
% \license, \credit, \contact, \maketitle, the factsheet, \part, \section, \appendix, \backmatter, \makecredit,
% \sidenote, \marginnote, marginfigure, margintable, fullwidth, algorithm, example and the boxes) changes its look by
% changing its style alone. Other options go to the style: \documentclass[style=pollis, 11pt, letterpaper]{pollis}.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{pollis}[2026/12/16 Pollis documents, in the style chosen by style=NAME]
\RequirePackage{kvoptions}
\SetupKeyvalOptions{family=pollis, prefix=pollis@}
\DeclareStringOption[pollis]{style}
\def\pollis@options{}
\DeclareDefaultOption{\edef\pollis@options{\pollis@options,\CurrentOption}}
\ProcessKeyvalOptions*
\IfFileExists{pollisstyle-\pollis@style.cls}{}{%
  \ClassError{pollis}{There is no style `\pollis@style'}{PollisTeX.styles() lists the styles; style=pollis is used.}%
  \def\pollis@style{pollis}}
\edef\pollis@load{\noexpand\LoadClass[\pollis@options]{pollisstyle-\pollis@style}}
\pollis@load
