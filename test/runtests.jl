using PollisTeX
using Test

const DOCUMENT = raw"""
\documentclass{article}
\usepackage{amsmath}
\begin{document}
The model is $y = \beta_0 + \beta_1 x + \varepsilon$.
\end{document}
"""

@testset "PollisTeX" begin
	@test PollisTeX.version() == v"0.17.0"

	mktempdir() do dir
		good = joinpath(dir, "good.tex")
		write(good, DOCUMENT)
		r = compile(good)
		@test (r.pdf, r.problems) == (joinpath(dir, "good.pdf"), PollisTeX.Problem[])
		@test startswith(read(r.pdf, String), "%PDF")

		bad = joinpath(dir, "bad.tex")
		write(bad, replace(DOCUMENT, "The model" => "\\nosuchmacro The model"))
		r = compile(bad; outdir = joinpath(dir, "build"))
		@test (r.pdf, r.problems) == (nothing, [PollisTeX.Problem(:error, "bad.tex", 4, "Undefined control sequence")])
		@test r.log == joinpath(dir, "build", "bad.log")

		# A .bib file in another folder, found through searchpath
		library = mkpath(joinpath(dir, "library"))
		write(joinpath(library, "library.bib"), "@article{breiman2001, author = {Breiman, Leo}, title = {Random Forests}, journal = {Machine Learning}, year = {2001}}\n")
		cited = joinpath(dir, "cited.tex")
		write(cited, replace(DOCUMENT, "\\end{document}" => "\\cite{breiman2001}\n\\bibliographystyle{plain}\n\\bibliography{library}\n\\end{document}"))
		r = compile(cited; searchpath = [library])
		@test (r.pdf, r.problems) == (joinpath(dir, "cited.pdf"), PollisTeX.Problem[])
	end
	@testset "styles" begin
		@test [s.name for s in styles()] == ["pollis", "tufte"]
		mktempdir() do dir
			document = raw"""
				\documentclass[style=STYLE, 11pt]{pollis}
				\title{A report} \subtitle{Its line} \kicker{Topic} \series{Domain Packages} \author{A. Reader} \license{MIT}
				\begin{document}
				\maketitle
				\begin{factsheet}\fact{Data}{Daily.}\fact{Model}{GARCH.}\end{factsheet}
				\tableofcontents
				\part{Results}
				\section{The model}Text.\sidenote{A note.}\footnote{Another.} More.\marginnote{An unnumbered note.}
				\begin{pbox}{Key point}Persistent.\end{pbox}
				\begin{figure}\rule{2cm}{1cm}\caption{A figure.}\end{figure}
				\begin{marginfigure}\rule{2cm}{1cm}\caption{In the margin.}\end{marginfigure}
				\begin{margintable}\begin{tabular}{lr}a & 1\end{tabular}\caption{A table.}\end{margintable}
				\begin{algorithm}{A loop.}
				\begin{verbatim}
				x = x - eta * grad(x)
				\end{verbatim}
				\end{algorithm}
				\begin{example}{Two steps.}From 10 to 9.\end{example}
				\begin{fullwidth}Across the page.\end{fullwidth}
				\appendix
				\section{Data}
				\backmatter
				\section{References}
				\makecredit
				\end{document}
				"""
			for style in styles()
				styled = joinpath(dir, "styled-$(style.name).tex")
				write(styled, replace(document, "STYLE" => style.name))
				r = compile(styled)
				@test (style.name, r.pdf, r.problems) == (style.name, joinpath(dir, "styled-$(style.name).pdf"), PollisTeX.Problem[])
			end
			unknown = joinpath(dir, "unknown.tex")
			write(unknown, replace(document, "style=STYLE, 11pt" => "style=nosuch"))
			r = compile(unknown)
			@test (r.pdf, r.problems) == (nothing, [PollisTeX.Problem(:error, "pollis.cls", 17, "Class pollis Error: There is no style `nosuch'.")])
		end
	end
	@testset "warmup" begin
		@test PollisTeX.warmup() === nothing
	end
end
