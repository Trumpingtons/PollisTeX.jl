# PollisTeX.jl

Typeset LaTeX documents from Julia, with nothing to install but this package.

PollisTeX.jl runs [Tectonic](https://github.com/tectonic-typesetting/tectonic) (MIT), a self-contained TeX/LaTeX
engine, downloaded (about 22 MB) and checked the first time it is needed.
Tectonic downloads the TeX packages a document uses as it meets them, so the first document takes a minute or so;
`PollisTeX.warmup()` does this ahead of time.

## Usage

```julia
using PollisTeX

r = compile("report.tex")   # the PDF and the log go next to it
r.pdf                       # the PDF, or nothing if there were errors
r.problems                  # the errors and warnings, each with its file and line
```

Tectonic runs TeX, BibTeX and makeindex as many times as needed. `outdir` puts the PDF elsewhere; `searchpath`, a
list of folders, holds files kept outside the document's folder, such as a shared `.bib`.

## Styles

`\documentclass[style=NAME]{pollis}` typesets a document in one of the styles of PollisTeX, which `styles()` lists.
Every style knows the same commands (`\title`, `\subtitle`, `\kicker`, `\maketitle`, the `factsheet`, `\part`,
`\appendix`, `\backmatter`, `\sidenote`, `algorithm`, `marginfigure` and others), so a document changes its look by
changing its style alone. `pollis` is the look of the Pollis vignettes; `tufte` is the layout of Edward Tufte's books,
with a wide margin for notes and figures. The vignette shows one document in each.

## Platforms

macOS, Linux and Windows, from Tectonic's own release builds. Tectonic uses XeTeX, so documents can use Unicode and
system fonts.

## License

MIT. Tectonic is distributed under the MIT license by the Tectonic Project.
