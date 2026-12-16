# Typesets the references of cited.bib in each citation style of PollisTeX, for the vignette: citations.tex, one
# \citationstyle line per style, with the style's name and title, how it cites two of the entries in the text, and the
# list of references as BibTeX wrote it for the style. Run from this folder: julia --project=PATH/TO/PollisTeX.jl citations.jl
using PollisTeX

const KEYS = ["FF1993a", "DH1997a", "BD1995a", "AGK2019a"]   # in the order cited, which numbered styles follow

"""The natbib settings of a citation style, from its pollisbib-NAME.tex."""
function natbib(name)
	line = only(filter(startswith("\\setcitestyle"), readlines(joinpath(PollisTeX.STYLES, "pollisbib-$name.tex"))))
	options = match(r"\\setcitestyle\{(.*)\}$", line)[1]
	aysep = something(match(r"aysep=\{([^}]*)\}", options), (nothing, ","))[1]
	return (numbers = occursin("numbers", options), square = occursin("square", options), aysep = aysep)
end

"""The entries of a .bbl file: (short label, year, text) for each, in its order."""
function entries(bbl)
	items = split(split(read(bbl, String), "\\begin{thebibliography}")[2], "\\harvarditem")[2:end]
	return map(items) do item
		item = replace(item, "\\end{thebibliography}" => "")
		m = match(r"^\[(?<short>[^\]]*)\]\{(?<full>[^}]*)\}\{(?<year>[^}]*)\}\{(?<key>[^}]*)\}\s*(?<text>.*)$"s, item)
		(key = m[:key], short = m[:short], year = m[:year], text = strip(replace(m[:text], r"\s+" => " ")))
	end
end

tectonic = PollisTeX.tectonic()
lines = String[]
for style in citations()
	dir = mktempdir()
	file = joinpath(dir, "cited.tex")
	write(file, """
		\\documentclass[citations=$(style.name)]{pollis}
		\\begin{document}
		$(join(["\\citet{$key}" for key in KEYS], ", ")).
		\\bibliography{cited}
		\\end{document}
		""")
	run(pipeline(`$tectonic --keep-intermediates --outdir $dir -Z search-path=$(@__DIR__) -Z search-path=$(PollisTeX.STYLES) $file`;
		stdout = devnull, stderr = devnull))
	items = entries(joinpath(dir, "cited.bbl"))
	settings = natbib(style.name)
	keys = [item.key for item in items]
	(settings.numbers ? keys == KEYS : sort(keys) == sort(KEYS)) || error("cited.bbl of $(style.name) does not list the entries")
	open_, close_ = settings.square ? ("[", "]") : ("(", ")")
	number(key) = findfirst(i -> i.key == key, items)
	entry(key) = items[number(key)]
	# \citet of the first entry and \citep of the last, as natbib writes them
	citet, citep = if settings.numbers
		"$(entry(KEYS[1]).short)~$(open_)$(number(KEYS[1]))$(close_)", "$(open_)$(number(KEYS[end]))$(close_)"
	else
		"$(entry(KEYS[1]).short) $(open_)$(entry(KEYS[1]).year)$(close_)",
		"$(open_)$(entry(KEYS[end]).short)$(settings.aysep) $(entry(KEYS[end]).year)$(close_)"
	end
	references = join([(settings.numbers ? "\\citationentry{[$n]~$(item.text)}" : "\\citationentry{$(item.text)}") for (n, item) in enumerate(items)], "\n")
	push!(lines, "\\citationstyle{$(style.name)}{$(style.title)}{$citet}{$citep}{%\n$references}")
	println(style.name)
end
write(joinpath(@__DIR__, "citations.tex"), """
	% The references of cited.bib in each citation style of PollisTeX, written by citations.jl
	$(join(lines, "\n"))
	""")
