# PollisTeX.jl

Typeset LaTeX documents from Julia, with nothing to install but this package.

PollisTeX.jl runs [Tectonic](https://github.com/tectonic-typesetting/tectonic) (MIT), a self-contained TeX/LaTeX
engine, downloaded the first time it is needed. Tectonic downloads the TeX packages a document uses, so
the first document takes a minute; `PollisTeX.warmup()` does this ahead of time.

## Usage

```julia
using PollisTeX

r = compile("report.tex")   # the PDF and the log go next to it
r.pdf                       # the PDF, or nothing if there were errors
r.problems                  # the errors and warnings, each with its file and line
```

`outdir` puts the PDF elsewhere; `searchpath` lists folders of shared files, such as a `.bib`.

## Styles

`\documentclass[style=NAME]{pollis}` chooses one of the styles `styles()` lists. Every style knows the same
commands, so a document changes its look by changing its style alone: `pollis`, the look of the Pollis vignettes,
`tufte`, after Edward Tufte's books, `tuftenew`, the same for books with chapters, `classic`, the classic LaTeX textbook, or `discreet`, a quiet look. `\documentclass[style=NAME]{pollisslides}` makes beamer slides in the same styles, so a
deck matches its report.

`citations=NAME` chooses how `\citet`, `\citep` and `\bibliography` look (`econometrica`, `jf`, `apa` and others:
`citations()`), and `algorithms=NAME` how algorithms written with algpseudocode look (`pollis`, `lined`, `clrs` or
`fortress`: `algorithms()`). The vignette shows each.

## Platforms

macOS, Linux and Windows, from Tectonic's release builds. Tectonic uses XeTeX: Unicode and system fonts work.

## License

MIT. Tectonic is distributed under the MIT license by the Tectonic Project. The `pollisbib-*.bst` files are changed
copies of Shiro Takeda's econ.bst, under the LaTeX Project Public License 1.3c.
