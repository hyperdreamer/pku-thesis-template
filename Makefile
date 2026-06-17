# Makefile (modernized for TeX Live 2026: XeLaTeX + ctex 2.x, UTF-8 sources)
# Legacy pdflatex + gbk2uni + convlof workflow removed; no longer needed.

JOBNAME=$(basename $(wildcard *.tex))
TEX=xelatex -interaction=nonstopmode -halt-on-error
BIBTEX=bibtex
READER=evince

.PHONY: all imgs figs doc clean

all: imgs figs doc

imgs:
	$(MAKE) -C $@

# Build standalone example figures in figures/ (any figures/*.tex -> *.pdf)
figs:
	@for f in figures/*.tex; do \
	  [ -e "$$f" ] || continue; \
	  echo "  building $$f"; \
	  (cd figures && $(TEX) $$(basename $$f)); \
	done

doc: imgs figs
	$(TEX) $(JOBNAME)
	$(BIBTEX) $(JOBNAME)
	$(TEX) $(JOBNAME)
	$(TEX) $(JOBNAME)

view: doc
	$(READER) $(JOBNAME).pdf &

clean:
	rm -f $(JOBNAME).aux $(JOBNAME).bbl $(JOBNAME).blg $(JOBNAME).log \
	      $(JOBNAME).lof $(JOBNAME).lot $(JOBNAME).toc $(JOBNAME).out \
	      $(JOBNAME).out.bak chaps/*.aux \
	      figures/*.aux figures/*.log
	cd imgs && $(MAKE) clean
