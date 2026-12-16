# Writes the citation styles of PollisTeX into styles/: for each style NAME, pollisbib-NAME.bst, the BibTeX style
# that sets its list of references, and pollisbib-NAME.tex, which tells natbib how its citations look in the text.
# Each .bst is econ.bst (Shiro Takeda's BibTeX style for economics, https://github.com/ShiroTakeda/econ-bst, LaTeX
# Project Public License 1.3c), read from Tectonic's bundle, with its settings changed as CITATIONS below says, and
# renamed, as that licence asks of a changed file. Run from the package's folder: julia --project gen/citations.jl
using PollisTeX, TOML

# A setting of econ.bst is a function whose body is one line in braces: `bst.title.pre => "{ \"``\" }"`. A value that
# is a String is a string of BibTeX's language, an Int a number. Each style starts from COMMON.
bst(value::Int) = "{ #$value }"
bst(value::String) = "{ \"" * value * "\" }"
bst(value::Tuple{Symbol, String}) = "{ " * value[2] * " }"   # (:code, "...") is BibTeX code as it is
code(text) = (:code, text)

const COMMON = Dict(
	"bst.use.bysame" => bst(0),
	"bst.use.nameorder" => bst(0),
	"bst.url.doi" => bst(2),
	"bst.notuse.absorder.field" => bst(1),
	"bst.notuse.order.field" => bst(1),
	"bst.institution.pre" => bst(" "),
)

# The title, linked to its DOI where the entry has one: for the styles of journals that print no DOI
linked_title(pre, post) = (
	"bst.title.pre" => bst(code("doi empty\$ { \"$pre\" } { \"$pre\\href{https://doi.org/\" doi * \"}{\" * } if\$")),
	"bst.title.post" => bst(code("doi empty\$ { \"$post\" } { \"}$post\" } if\$")),
	"bst.show.doi" => bst(0),
)
# The DOI after the entry, as a link that shows it after `shown`: doi:10.1038/323533a0, or a URL as a whole
shown_doi(pre, shown) = (
	"bst.show.doi" => bst(1),
	"bst.doi.pre" => bst(code(startswith(shown, "https") ? "\"$pre\\href{https://doi.org/\" doi * \"}{\\nolinkurl{$shown\" *" :
		"\"$pre\\href{https://doi.org/\" doi * \"}{$shown\\nolinkurl{\" *")),
	"bst.doi.post" => bst("}}"),
)

const CITATIONS = [
	# The look of the Pollis vignettes: Rumelhart, D. E., Hinton, G. E. and Williams, R. J. (1986). Title. Journal,
	# 323(6088), 533--536. doi:...; in the text (Rumelhart, Hinton and Williams, 1986), Wei et al. from four authors
	(name = "pollis", natbib = "authoryear,round,aysep={,},yysep={;}", tight = false, settings = Dict(
		"bst.author.name" => bst(1), "bst.first.name.initial" => bst(1),
		"bst.and" => bst(" and "), "bst.ands" => bst(" and "), "bst.cite.and" => bst(" and "), "bst.cite.ands" => bst(" and "),
		"bst.and.others.num" => bst(4),
		"bst.year.pre" => bst(" ("), "bst.year.post" => bst("). "), "bst.year.na.pre" => bst(" ("), "bst.year.na.post" => bst("). "),
		"bst.title.pre" => bst(""), "bst.title.post" => bst("."),
		"bst.journal.pre" => bst(" \\textit{"), "bst.journal.post" => bst("}"),
		"bst.volume.pre" => bst(", "), "bst.number.pre" => bst("("), "bst.number.post" => bst(")"),
		"bst.pages.pre" => bst(", "), "bst.page.pre" => bst(", "),
		"bst.publisher.pre" => bst(". "), "bst.address.position" => bst(1), "bst.address.pre" => bst(", "),
		"bst.in" => bst(" In "), "bst.editors" => bst(" (eds.) "), "bst.editor" => bst(" (ed.) "),
		"bst.url.pre" => bst(". \\url{"),
		shown_doi(". ", "doi:")...,
	)),
	# Econometrica: Fama, E. F., and K. R. French (1993): "Title," Journal, 33, 3--56; names in small capitals
	(name = "econometrica", natbib = "authoryear,round,aysep={,},yysep={,}", tight = false, settings = Dict(
		"bst.use.bysame" => bst(1),
		"bst.author.name" => bst(0), "bst.first.name.initial" => bst(1),
		"bst.and" => bst(", and "), "bst.ands" => bst(", and "), "bst.cite.and" => bst(" and "), "bst.cite.ands" => bst(", and "),
		"bst.and.others.num" => bst(4),
		"bst.author.pre" => bst("\\textsc{"), "bst.author.post" => bst("}"),
		"bst.year.pre" => bst(" ("), "bst.year.post" => bst("): "), "bst.year.na.pre" => bst(" ("), "bst.year.na.post" => bst("): "),
		linked_title("``", ",''")...,
		"bst.journal.pre" => bst(" \\textit{"), "bst.journal.post" => bst("}"),
		"bst.volume.pre" => bst(", "), "bst.hide.number" => bst(1), "bst.pages.pre" => bst(", "), "bst.page.pre" => bst(", "),
		"bst.address.pre" => bst(". "), "bst.publisher.pre" => bst(": "),
		"bst.editor.btitle.order" => bst(1), "bst.btitle.editors.sep" => bst(", "), "bst.editors" => bst("ed."), "bst.editor" => bst("ed."),
		"bst.editor.name" => bst(2), "bst.editor.and" => bst(" and "),
		"bst.url.pre" => bst(", \\url{"),
	)),
	# The Journal of Finance: Fama, Eugene F., and Kenneth R. French, 1993, Title in sentence case, Journal 33, 3--56
	(name = "jf", natbib = "authoryear,round,aysep={,},yysep={,}", tight = false, settings = Dict(
		"bst.use.bysame" => bst(1),
		"bst.author.name" => bst(0), "bst.first.name.initial" => bst(0),
		"bst.and" => bst(", and "), "bst.ands" => bst(", and "), "bst.cite.and" => bst(" and "), "bst.cite.ands" => bst(", and "),
		"bst.and.others.num" => bst(3),
		"bst.year.pre" => bst(", "), "bst.year.post" => bst(", "), "bst.year.na.pre" => bst(", "), "bst.year.na.post" => bst(", "),
		"bst.title.lower.case" => bst(1), linked_title("", ",")...,
		"bst.journal.pre" => bst(" \\textit{"), "bst.journal.post" => bst("}"),
		"bst.volume.pre" => bst(" "), "bst.hide.number" => bst(1), "bst.pages.pre" => bst(", "), "bst.page.pre" => bst(", "),
		"bst.publisher.pre" => bst(" ("), "bst.address.position" => bst(1), "bst.address.post" => bst(")"),
		"bst.editors" => bst(", eds.:"), "bst.editor" => bst(", ed.:"), "bst.editor.name" => bst(2), "bst.editor.and" => bst(" and "),
		"bst.url.pre" => bst(", \\url{"),
	)),
	# Journal of Financial Economics: Fama, E.F., French, K.R., 1993. Title in sentence case. Journal 33, 3--56.
	(name = "jfe", natbib = "authoryear,round,aysep={,},yysep={,}", tight = true, settings = Dict(
		"bst.author.name" => bst(1), "bst.first.name.initial" => bst(1),
		"bst.and" => bst(", "), "bst.ands" => bst(", "), "bst.cite.and" => bst(" and "), "bst.cite.ands" => bst(" and "),
		"bst.and.others.num" => bst(3),
		"bst.year.pre" => bst(", "), "bst.year.post" => bst(". "), "bst.year.na.pre" => bst(", "), "bst.year.na.post" => bst(". "),
		"bst.title.lower.case" => bst(1), linked_title("", ".")...,
		"bst.book.pre" => bst(" "), "bst.book.post" => bst(""), "bst.btitle.pre" => bst(" "), "bst.btitle.post" => bst(""),
		"bst.journal.pre" => bst(" "), "bst.journal.post" => bst(""),
		"bst.volume.pre" => bst(" "), "bst.hide.number" => bst(1), "bst.pages.pre" => bst(", "), "bst.page.pre" => bst(", "),
		"bst.publisher.pre" => bst(". "), "bst.address.position" => bst(1), "bst.address.pre" => bst(", "),
		"bst.in" => bst(" In: "), "bst.editors" => bst(" (Eds.),"), "bst.editor" => bst(" (Ed.),"),
		"bst.inpages.pre" => bst(", pp."), "bst.inpage.pre" => bst(", p."),
		"bst.url.pre" => bst(". \\url{"),
	)),
	# The American Economic Review: Fama, Eugene F., and Kenneth R. French. 1993. "Title." Journal 33 (1): 3--56.
	(name = "aer", natbib = "authoryear,round,aysep={,},yysep={,}", tight = false, settings = Dict(
		"bst.author.name" => bst(0), "bst.first.name.initial" => bst(0),
		"bst.and" => bst(", and "), "bst.ands" => bst(", and "), "bst.cite.and" => bst(" and "), "bst.cite.ands" => bst(", and "),
		"bst.and.others.num" => bst(4),
		"bst.year.pre" => bst(". "), "bst.year.post" => bst(". "), "bst.year.na.pre" => bst(". "), "bst.year.na.post" => bst(". "),
		linked_title("``", ".''")...,
		"bst.journal.pre" => bst(" \\textit{"), "bst.journal.post" => bst("}"),
		"bst.volume.pre" => bst(" "), "bst.number.pre" => bst(" ("), "bst.number.post" => bst(")"),
		"bst.pages.pre" => bst(": "), "bst.page.pre" => bst(": "),
		"bst.inpages.pre" => bst(", "), "bst.inpage.pre" => bst(", "),
		"bst.address.pre" => bst(". "), "bst.publisher.pre" => bst(": "),
		"bst.in" => bst(" In "), "bst.editor.btitle.order" => bst(1), "bst.btitle.editors.sep" => bst(", "),
		"bst.editors" => bst("ed."), "bst.editor" => bst("ed."), "bst.editor.by" => bst(" "),
		"bst.editor.name" => bst(2), "bst.editor.and" => bst(" and "),
		"bst.url.pre" => bst(". \\url{"),
	)),
	# APA, 7th edition: Fama, E. F., & French, K. R. (1993). Title in sentence case. Journal, 33(1), 3--56. https://doi.org/...
	(name = "apa", natbib = "authoryear,round,aysep={,},yysep={,}", tight = false, settings = Dict(
		"bst.author.name" => bst(1), "bst.first.name.initial" => bst(1),
		"bst.and" => bst(", \\& "), "bst.ands" => bst(", \\& "), "bst.cite.and" => bst(" and "), "bst.cite.ands" => bst(" and "),
		"bst.and.others.num" => bst(3), "bst.max.author.num" => bst(20), "bst.max.author.num.display" => bst(19),
		"bst.year.pre" => bst(" ("), "bst.year.post" => bst("). "), "bst.year.na.pre" => bst(" ("), "bst.year.na.post" => bst("). "),
		"bst.title.lower.case" => bst(1), "bst.title.pre" => bst(""), "bst.title.post" => bst("."),
		"bst.journal.pre" => bst(" \\textit{"), "bst.journal.post" => bst("}"),
		"bst.volume.pre" => bst(", \\textit{"), "bst.volume.post" => bst("}"), "bst.number.pre" => bst("("), "bst.number.post" => bst(")"),
		"bst.pages.pre" => bst(", "), "bst.page.pre" => bst(", "),
		"bst.publisher.pre" => bst(". "), "bst.address.position" => bst(1), "bst.address.pre" => bst(", "),
		"bst.in" => bst(" In "), "bst.editors" => bst(" (Eds.),"), "bst.editor" => bst(" (Ed.),"),
		"bst.editor.name" => bst(2), "bst.editor.and" => bst(" \\& "),
		"bst.inpages.pre" => bst(" (pp."), "bst.inpage.pre" => bst(" (p."), "bst.inpages.post" => bst(")"),
		"bst.url.pre" => bst(". \\url{"),
		shown_doi(". ", "https://doi.org/")...,
	)),
	# The Chicago Manual of Style, author-date: Fama, Eugene F., and Kenneth R. French. 1993. "Title." Journal 33 (1):
	# 3--56. https://doi.org/...; in the text (Fama and French 1993), with no comma
	(name = "chicago", natbib = "authoryear,round,aysep={},yysep={,}", tight = false, settings = Dict(
		"bst.author.name" => bst(0), "bst.first.name.initial" => bst(0),
		"bst.and" => bst(", and "), "bst.ands" => bst(", and "), "bst.cite.and" => bst(" and "), "bst.cite.ands" => bst(", and "),
		"bst.and.others.num" => bst(4),
		"bst.year.pre" => bst(". "), "bst.year.post" => bst(". "), "bst.year.na.pre" => bst(". "), "bst.year.na.post" => bst(". "),
		"bst.title.pre" => bst("``"), "bst.title.post" => bst(".''"),
		"bst.journal.pre" => bst(" \\textit{"), "bst.journal.post" => bst("}"),
		"bst.volume.pre" => bst(" "), "bst.number.pre" => bst(" ("), "bst.number.post" => bst(")"),
		"bst.pages.pre" => bst(": "), "bst.page.pre" => bst(": "),
		"bst.inpages.pre" => bst(", "), "bst.inpage.pre" => bst(", "),
		"bst.address.pre" => bst(". "), "bst.publisher.pre" => bst(": "),
		"bst.in" => bst(" In "), "bst.editor.btitle.order" => bst(1), "bst.btitle.editors.sep" => bst(", "),
		"bst.editors" => bst("edited"), "bst.editor" => bst("edited"),
		"bst.editor.name" => bst(2), "bst.editor.and" => bst(" and "),
		"bst.url.pre" => bst(". \\url{"),
		shown_doi(". ", "https://doi.org/")...,
	)),
	# IEEE, numbered in the order cited: [1] E. F. Fama and K. R. French, "Title," Journal, vol. 33, no. 1, pp. 3--56, 1993.
	(name = "ieee", natbib = "numbers,square,comma", tight = false, settings = Dict(
		"bst.author.name" => bst(2), "bst.first.name.initial" => bst(1),
		"bst.and" => bst(" and "), "bst.ands" => bst(", and "), "bst.cite.and" => bst(" and "), "bst.cite.ands" => bst(", and "),
		"bst.and.others.num" => bst(3), "bst.max.author.num" => bst(6), "bst.max.author.num.display" => bst(1),
		"bst.no.sort" => bst(1),
		"bst.year.position" => bst(1),
		"bst.year.pre" => bst(", "), "bst.year.post" => bst(""), "bst.year.na.pre" => bst(", "), "bst.year.na.post" => bst(""),
		linked_title(", ``", ",''")...,
		"bst.journal.pre" => bst(" \\textit{"), "bst.journal.post" => bst("}"),
		"bst.volume.pre" => bst(", vol.~"), "bst.number.pre" => bst(", no.~"), "bst.number.post" => bst(""),
		"bst.pages.pre" => bst(", pp."), "bst.page.pre" => bst(", p."),
		"bst.book.pre" => bst(", \\textit{"), "bst.btitle.pre" => bst("\\textit{"),
		"bst.editors" => bst(", Eds.,"), "bst.editor" => bst(", Ed.,"),
		"bst.address.pre" => bst(". "), "bst.publisher.pre" => bst(": "),
		"bst.url.pre" => bst(". [Online]. Available: \\url{"),
	)),
]

# Changes to econ.bst's code, each made once, before the settings: seven settings more, editors' names in an order of
# their own (format.editor.names, a copy of format.names), the publisher after the title with the address's
# punctuation when there is no address, the pages of a chapter or a paper in proceedings with a punctuation of their
# own, and a technical report named by its institution alone (pollis.bib gives the series and number there:
# NBER Working Paper 26340), with "Technical Report" only when the entry has a type or a number.
const PATCHES = [
	"FUNCTION {bst.page.post}\n{ \"\" }    % (default)\n" => """
		FUNCTION {bst.page.post}
		{ "" }    % (default)

		% How editors' names are written, as bst.author.name (PollisTeX):
		%
		FUNCTION {bst.editor.name}
		{ bst.author.name }

		% The string between booktitle and editors, in the order booktitle -> editors (PollisTeX):
		%
		FUNCTION {bst.btitle.editors.sep}
		{ " " }

		% The strings before the pages of an entry that is not an article (PollisTeX):
		%
		FUNCTION {bst.inpages.pre}
		{ bst.pages.pre }

		FUNCTION {bst.inpage.pre}
		{ bst.page.pre }

		FUNCTION {bst.inpages.post}
		{ bst.pages.post }

		% The string between bst.editors (or bst.editor) and the names, in the order booktitle -> editors, and between
		% the names of two editors (PollisTeX):
		%
		FUNCTION {bst.editor.by}
		{ " by " }

		FUNCTION {bst.editor.and}
		{ bst.and }
		""",
	"{ bst.editors \" by \" * }" => "{ bst.editors bst.editor.by * }",
	"{ bst.editor  \" by \" * }" => "{ bst.editor bst.editor.by * }",
	"      editor format.names *\n" => "      editor format.editor.names *\n",
	"{ bst.in format.btitle * \" \" * format.editors.x * }" => "{ bst.in format.btitle * bst.btitle.editors.sep * format.editors.x * }",
	"{ bst.pages.pre pages n.dashify tie.or.space.connect * bst.pages.post }" => "{ type\$ \"article\" = { bst.pages.pre } { bst.inpages.pre } if\$ pages n.dashify tie.or.space.connect * type\$ \"article\" = { bst.pages.post } { bst.inpages.post } if\$ }",
	"{ bst.page.pre pages tie.or.space.connect" => "{ type\$ \"article\" = { bst.page.pre } { bst.inpage.pre } if\$ pages tie.or.space.connect",
	"""
	FUNCTION {format.publisher}
	{ publisher empty\$
	    { "" }
	    { bst.publisher.pre publisher * bst.publisher.post * }
	  if\$
	}
	""" => """
	FUNCTION {format.publisher}
	{ publisher empty\$
	    { "" }
	    { address empty\$ bst.address.position #0 = and
	        { bst.address.pre }
	        { bst.publisher.pre }
	      if\$
	      publisher * bst.publisher.post *
	      address empty\$ bst.address.position #0 = not and
	        { bst.address.post * }
	        'skip\$
	      if\$ }
	  if\$
	}
	""",
	"""
	FUNCTION {format.tr.number}
	{ type empty\$
	    { bst.techrep }
	    { " " type * }
	  if\$
	  number empty\$
	    { "t" change.case\$ }
	    { number tie.or.space.connect }
	  if\$
	}
	""" => """
	FUNCTION {format.tr.number}
	{ type empty\$ number empty\$ and
	    { "" }
	    { type empty\$
	        { bst.techrep }
	        { type }
	      if\$
	      number empty\$
	        'skip\$
	        { number tie.or.space.connect }
	      if\$
	      " " swap\$ *
	      institution empty\$
	        'skip\$
	        { "," * }
	      if\$
	    }
	  if\$
	}
	""",
	"  format.tr.number output.nonnull.nocomma\n" => "  format.tr.number output.nocomma\n",
	"  format.institution \"institution\" output.check.nocomma\n  format.address output.nocomma\n" =>
		"  format.institution \"institution\" output.check.nocomma\n  address empty\$ { \"\" } { \", \" address * } if\$ output.nocomma\n",
]

"""econ.bst with the changes of PATCHES and the settings of `style`: each function's body replaced, the first line in
braces after its name."""
function derive(source, style)
	settings = merge(COMMON, style.settings)
	text = source
	for (old, new) in PATCHES
		count(old, text) == 1 || error("econ.bst does not have this once: $old")
		text = replace(text, old => new)
	end
	# format.editor.names: format.names, with the editors' order of names
	names = match(r"FUNCTION \{format\.names\}\n.*?\n\}\n"s, text).match
	text = replace(text, names => names * "\n" * replace(names, "{format.names}" => "{format.editor.names}", "bst.author.name" => "bst.editor.name",
		"{ bst.and * t * }" => "{ bst.editor.and * t * }"))
	for (setting, value) in settings
		pattern = Regex("(FUNCTION \\{" * replace(setting, "." => "\\.") * "\\}\\n(?:%[^\\n]*\\n)*)\\{[^\\n]*\\}")
		occursin(pattern, text) || error("econ.bst has no setting $setting")
		text = replace(text, pattern => SubstitutionString("\\1" * replace(value, "\\" => "\\\\")); count = 1)
	end
	if style.tight
		# Initials with no space between them: E.F.
		text = replace(text, "{, f.}" => "{, f{.}.}", "{f.~}" => "{f{.}.~}")
	end
	header = """
		%% pollisbib-$(style.name).bst: the citation style $(style.name) of PollisTeX.jl, written by gen/citations.jl.
		%% It is econ.bst, version $(match(r"Version: ([0-9.]+)", source)[1]), by Shiro Takeda (https://github.com/ShiroTakeda/econ-bst),
		%% with its settings and some of its functions changed, and renamed: a changed file, distributed under the LaTeX
		%% Project Public License 1.3c as econ.bst is. The notice of econ.bst follows.
		"""
	return header * text
end

tectonic = PollisTeX.tectonic()
source = read(pipeline(`$tectonic -X bundle cat econ.bst`; stderr = devnull), String)
occursin("econ.bst: BibTeX style file for papers in economics", source) || error("Tectonic's bundle has no econ.bst")
styles = joinpath(dirname(@__DIR__), "styles")
table = Dict{String, Any}()
for style in CITATIONS
	write(joinpath(styles, "pollisbib-$(style.name).bst"), derive(source, style))
	write(joinpath(styles, "pollisbib-$(style.name).tex"), """
		% pollisbib-$(style.name).tex: how natbib sets the citations of the citation style $(style.name), and its BibTeX style;
		% read by pollis.cls for \\documentclass[citations=$(style.name)]{pollis}. Written by gen/citations.jl.
		\\setcitestyle{$(style.natbib)}
		\\bibliographystyle{pollisbib-$(style.name)}
		""")
	println("pollisbib-$(style.name)")
end
