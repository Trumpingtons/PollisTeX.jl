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
		@test [s.name for s in styles()] == ["classic", "discreet", "pollis", "tufte", "tuftenew"]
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
			@test (r.pdf, r.problems) == (nothing, [PollisTeX.Problem(:error, "pollis.cls", 23, "Class pollis Error: There is no style `nosuch'.")])
		end
	end
	@testset "citations" begin
		@test [c.name for c in citations()] == ["aer", "apa", "chicago", "econometrica", "ieee", "jf", "jfe", "pollis"]
		mktempdir() do dir
			write(joinpath(dir, "cited.bib"), raw"""
				@article{FF1993, author = {Fama, Eugene F. and French, Kenneth R.}, title = {Common Risk Factors in the Returns on Stocks and Bonds},
				  journal = {Journal of Financial Economics}, volume = {33}, number = {1}, pages = {3-56}, year = {1993}, doi = {10.1016/0304-405X(93)90023-5}}
				@book{DH1997, author = {Davison, Anthony C. and Hinkley, David V.}, title = {Bootstrap Methods and their Application},
				  publisher = {Cambridge University Press}, year = {1997}}
				@incollection{BD1995, author = {Buckheit, Jonathan B. and Donoho, David L.}, editor = {Antoniadis, Anestis and Oppenheim, Georges},
				  title = {WaveLab and Reproducible Research}, booktitle = {Wavelets and Statistics}, publisher = {Springer}, address = {New York},
				  pages = {55-81}, year = {1995}}
				@techreport{AGK2019, author = {Arnoud, Antoine and Guvenen, Fatih and Kleineberg, Tatjana}, title = {Benchmarking Global Optimizers},
				  institution = {NBER Working Paper 26340}, address = {Cambridge, MA}, year = {2019}}
				""")
			document = raw"""
				\documentclass[style=STYLE, citations=CITATIONS]{pollis}
				\begin{document}
				\citet{FF1993} and \citep{DH1997, BD1995}; \citep[p.~5]{AGK2019}.
				\bibliography{cited}
				\end{document}
				"""
			for (style, citation) in [[("pollis", c.name) for c in citations()]; ("tufte", "econometrica")]
				cited = joinpath(dir, "cited-$style-$citation.tex")
				write(cited, replace(document, "STYLE" => style, "CITATIONS" => citation))
				r = compile(cited)
				@test (style, citation, r.pdf, r.problems) == (style, citation, joinpath(dir, "cited-$style-$citation.pdf"), PollisTeX.Problem[])
			end
			unknown = joinpath(dir, "unknown.tex")
			write(unknown, replace(document, "STYLE" => "pollis", "CITATIONS" => "nosuch"))
			r = compile(unknown)
			@test (r.pdf, r.problems) == (nothing, [PollisTeX.Problem(:error, "pollis.cls", 32, "Class pollis Error: There is no citation style `nosuch'.")])
		end
	end
	@testset "algorithms" begin
		@test [a.name for a in algorithms()] == ["clrs", "fortress", "lined", "pollis"]
		mktempdir() do dir
			document = raw"""
				\documentclass[style=STYLE, algorithms=ALGORITHMS]{pollis}
				\begin{document}
				\begin{algorithm}{The perceptron.}
				\begin{algorithmic}[1]
				\Require examples $x_i \in \Type{\mathbb{R}}^d$ with labels $y_i \in \Type{Int}$
				\Procedure{Perceptron}{$x, y, n$}
				  \State $w \gets 0$
				  \While{$\NOT \mathit{done} \AND \TRUE$}
				    \For{$i \gets 1 \TO n$}
				      \If{$y_i \, (w \cdot x_i) \le 0$} \Comment{wrong side}
				        \State $w \gets w + y_i x_i$
				      \ElsIf{$\FALSE \OR \TRUE$}
				        \State \Call{Sign}{$w$}
				      \Else
				        \State $w \gets w$
				      \EndIf
				    \EndFor
				  \EndWhile
				  \State \Call{Print}{\String{trained}}
				  \State \Return $w$
				\EndProcedure
				\end{algorithmic}
				\end{algorithm}
				\end{document}
				"""
			for style in styles(), algorithm in algorithms()
				file = joinpath(dir, "algorithm-$(style.name)-$(algorithm.name).tex")
				write(file, replace(document, "STYLE" => style.name, "ALGORITHMS" => algorithm.name))
				r = compile(file)
				@test (style.name, algorithm.name, r.pdf, r.problems) == (style.name, algorithm.name, joinpath(dir, "algorithm-$(style.name)-$(algorithm.name).pdf"), PollisTeX.Problem[])
			end
			# A document with algorithm2e of its own keeps it
			own = joinpath(dir, "own.tex")
			write(own, raw"""
				\documentclass{pollis}
				\usepackage[ruled]{algorithm2e}
				\begin{document}
				\begin{algorithm}[H]\For{$i \in 1:n$}{$w \leftarrow w + x_i$}\caption{Own}\end{algorithm}
				\end{document}
				""")
			r = compile(own)
			# algorithm2e's own source has bytes that are not UTF-8, which XeTeX warns of
			@test (r.pdf, filter(p -> p.kind == :error, r.problems)) == (joinpath(dir, "own.pdf"), PollisTeX.Problem[])
			slides = joinpath(dir, "slides.tex")
			write(slides, raw"""
				\documentclass[algorithms=fortress]{pollisslides}
				\begin{document}
				\begin{frame}{An algorithm}
				\begin{algorithmic}
				\For{$i \gets 1 \TO n$}\State $w \gets w + x_i$\EndFor
				\end{algorithmic}
				\end{frame}
				\end{document}
				""")
			r = compile(slides)
			@test (r.pdf, r.problems) == (joinpath(dir, "slides.pdf"), PollisTeX.Problem[])
			unknown = joinpath(dir, "unknown.tex")
			write(unknown, replace(document, "STYLE" => "pollis", "ALGORITHMS" => "nosuch"))
			r = compile(unknown)
			@test (r.pdf, r.problems) == (nothing, [PollisTeX.Problem(:error, "pollisalg.tex", 11, "Class pollis Error: There is no algorithm style `nosuch'.")])
		end
	end
	@testset "slides" begin
		mktempdir() do dir
			write(joinpath(dir, "cited.bib"), raw"""
				@book{DH1997, author = {Davison, Anthony C. and Hinkley, David V.}, title = {Bootstrap Methods and their Application},
				  publisher = {Cambridge University Press}, year = {1997}}
				""")
			deck = raw"""
				\documentclass[style=STYLE, citations=jf]{pollisslides}
				\title{A deck} \subtitle{Its line} \kicker{Topic} \series{Domain Packages} \author{A. Reader} \date{1 May 2026}
				\begin{document}
				\begin{frame}[plain,c]\titlepage\end{frame}
				\partframe{Results}
				\begin{frame}[fragile]{The model}
				\framesubtitle{Step 1}
				Text with $x^2$, \citet{DH1997} and \menupath{Model\gt GARCH}.
				\begin{codebox}
				\begin{Verbatim}
				x = x - eta * grad(x)^2
				\end{Verbatim}
				\end{codebox}
				\end{frame}
				\begin{frame}[allowframebreaks]{A long list}
				\begin{itemize}\item One\item Two\end{itemize}
				\end{frame}
				\begin{frame}[allowframebreaks]{References}
				\bibliography{cited}
				\end{frame}
				\end{document}
				"""
			for style in styles()
				slides = joinpath(dir, "slides-$(style.name).tex")
				write(slides, replace(deck, "STYLE" => style.name))
				r = compile(slides)
				@test (style.name, r.pdf, r.problems) == (style.name, joinpath(dir, "slides-$(style.name).pdf"), PollisTeX.Problem[])
			end
			unknown = joinpath(dir, "unknown.tex")
			write(unknown, replace(deck, "style=STYLE" => "style=nosuch"))
			r = compile(unknown)
			@test (r.pdf, r.problems) == (nothing, [PollisTeX.Problem(:error, "pollisslides.cls", 122, "Class pollisslides Error: There is no style `nosuch'.")])
		end
	end
	@testset "warmup" begin
		@test PollisTeX.warmup() === nothing
	end
end
