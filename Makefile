.PHONY: cv watch clean distclean

LATEXMK = latexmk

# Build cv.pdf (temporary files go to build/)
cv:
	$(LATEXMK)

# Rebuild automatically every time a file is saved (Ctrl+C to stop)
watch:
	$(LATEXMK) -pvc

# Remove auxiliary files, keep the PDF
clean:
	$(LATEXMK) -c

# Remove everything that was generated, including cv.pdf
distclean:
	$(LATEXMK) -C
