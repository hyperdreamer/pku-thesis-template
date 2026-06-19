# Makefile — generate PKU logo/wordmark images from PostScript sources.
# File-based rules: each image regenerates only when its .ps source changes.

GS    = gs
OPTS  = -q -dSAFER -dNOPAUSE -dBATCH
LOGOG = -dDEVICEWIDTHPOINTS=400 -dDEVICEHEIGHTPOINTS=400
WORDG = -dDEVICEWIDTHPOINTS=525 -dDEVICEHEIGHTPOINTS=150

.PHONY: all eps pdf clean

all: pdf eps

pdf: pkulogo.pdf pkuword.pdf
eps: pkulogo.eps pkuword.eps

pkulogo.pdf: pkulogo.ps
	$(GS) $(OPTS) -sDEVICE=pdfwrite $(LOGOG) -sOutputFile=$@ -f $<
pkuword.pdf: pkuword.ps
	$(GS) $(OPTS) -sDEVICE=pdfwrite $(WORDG) -sOutputFile=$@ -f $<

pkulogo.eps: pkulogo.ps
	$(GS) $(OPTS) -sDEVICE=eps2write $(LOGOG) -sOutputFile=$@ -f $<
pkuword.eps: pkuword.ps
	$(GS) $(OPTS) -sDEVICE=eps2write $(WORDG) -sOutputFile=$@ -f $<

clean:
	-@rm -f *.pdf *.eps
