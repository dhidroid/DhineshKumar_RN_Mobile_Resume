.PHONY: pdf verify

pdf:
	mkdir -p build
	latexmk -lualatex -interaction=nonstopmode -halt-on-error -outdir=build main.tex

verify: pdf
	pdfinfo build/main.pdf | awk '/^Pages:/ { if ($$2 != 1) { print "Expected a one-page resume, got " $$2 " pages"; exit 1 } found = 1 } END { if (!found) { print "Could not read PDF page count"; exit 1 } }'
