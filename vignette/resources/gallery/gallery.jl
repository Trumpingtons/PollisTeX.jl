# Typesets the example document and the example slides in each style of PollisTeX, for the gallery of the vignette:
# example-NAME.pdf and slides-NAME.pdf for each style. Run from this folder: julia --project=PATH/TO/PollisTeX.jl gallery.jl
using PollisTeX

# The values of the example: gradient descent on f(x, y) = (x^2 + 10y^2)/2 from (10, 1)
f(p) = (p[1]^2 + 10p[2]^2) / 2
grad(p) = [p[1], 10p[2]]
function path(eta, n)
	p = [10.0, 1.0]
	points = [p]
	for _ in 1:n
		p = p .- eta .* grad(p)
		push!(points, p)
	end
	return points
end
function steps(eta; tol = 1e-6, most = 10_000)
	p, k = [10.0, 1.0], 0
	while sqrt(sum(abs2, grad(p))) >= tol && k < most
		p, k = p .- eta .* grad(p), k + 1
	end
	return k == most ? "never" : string(k)
end
println("Steps: ", join(["$eta => $(steps(eta))" for eta in (0.02, 0.05, 0.1, 0.15, 0.18, 0.19, 0.2)], ", "))
println("Path, eta = 0.15: ", join(["($(round(p[1]; digits = 4)), $(round(p[2]; digits = 4)))" for p in path(0.15, 10)], " "))
for eta in (0.05, 0.15)
	println("log10 f, eta = $eta: ", join(["($k,$(round(log10(f(p)); digits = 3)))" for (k, p) in zip(0:60, path(eta, 60)) if k % 5 == 0], " "))
end
println("Two steps of 0.1: ", path(0.1, 2), " ", f.(path(0.1, 2)))

# The example document and the example slides, in each style
for (example, class) in (("example", "pollis"), ("slides", "pollisslides"))
	source = read("$example.tex", String)
	for style in styles()
		file = "$example-$(style.name).tex"
		write(file, replace(source, "\\documentclass[style=pollis]{$class}" => "\\documentclass[style=$(style.name)]{$class}"))
		result = compile(file)
		result.pdf === nothing && error("$file did not compile:\n$(join(result.problems, '\n'))")
		foreach(println, result.problems)
		for ext in (".tex", ".log", ".vrb", ".nav", ".snm", ".toc", ".out")
			rm(splitext(file)[1] * ext; force = true)
		end
		println(style.name, ": ", result.pdf)
	end
end
