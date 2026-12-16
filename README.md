# PollisTeX.jl

Typeset LaTeX documents from Julia, with nothing to install but this package.

PollisTeX.jl runs [Tectonic](https://github.com/tectonic-typesetting/tectonic) (MIT), a self-contained TeX/LaTeX
engine, downloaded (about 22 MB) the first time it is needed. Tectonic downloads the TeX packages a document uses, so
the first document takes a minute; `PollisTeX.warmup()` does this ahead of time.

## Usage

```julia
using PollisTeX

r = compile("report.tex")   # the PDF and the log go next to it
r.pdf                       # the PDF, or nothing if there were errors
r.problems                  # the errors and warnings, each with its file and line
```

`outdir` puts the PDF elsewhere; `searchpath` lists folders of files kept outside the document's folder, such as a
shared `.bib`.

## Styles

`\documentclass[style=NAME]{pollis}` chooses one of the styles `styles()` lists.
Every style knows the same commands (`\maketitle`, the `factsheet`, `\sidenote`, `marginfigure` and others), so a
document changes its look by changing its style alone: `pollis`, the look of the Pollis vignettes, `tufte`, after
Edward Tufte's books, with a wide margin for notes, `classic`, the classic LaTeX textbook, or
`discreet`, a quiet modern look.

`citations=NAME` chooses how `\citet`, `\citep` and `\bibliography` look: `econometrica`, `jf`, `jfe`, `aer`, `apa`,
`chicago`, `ieee` or `pollis`, which `citations()` lists. The vignette shows each.

## Platforms

macOS, Linux and Windows, from Tectonic's release builds. Tectonic uses XeTeX: Unicode and system fonts work.

## License

MIT. Tectonic is distributed under the MIT license by the Tectonic Project. The `pollisbib-*.bst` files are changed
copies of Shiro Takeda's econ.bst, under the LaTeX Project Public License 1.3c.
