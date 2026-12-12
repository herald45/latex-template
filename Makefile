# Compile chaque modèle dans son propre dossier build/.
LATEXMK := latexmk -pdf -interaction=nonstopmode -halt-on-error -cd

DOCS := resume/main.tex report/main.tex report-partner/main.tex slides/main.tex

.PHONY: all resume report report-partner slides check test previews clean

all: resume report report-partner slides

resume:
	$(LATEXMK) -outdir=build resume/main.tex

report:
	$(LATEXMK) -outdir=build report/main.tex

report-partner:
	$(LATEXMK) -outdir=build report-partner/main.tex

slides:
	$(LATEXMK) -outdir=build slides/main.tex

# Compile tout, vérifie que le CV tient sur 1 page et qu'il n'y a aucune boîte qui déborde.
check: all
	@grep -q '^Output written on .* (1 page' resume/build/main.log \
	  || { echo "Le CV dépasse une page"; exit 1; }
	@for d in resume report report-partner slides; do \
	  if grep -q "Overfull \\\\hbox" $$d/build/main.log; then \
	    echo "Overfull hbox dans $$d"; grep "Overfull" $$d/build/main.log; exit 1; fi; \
	done
	@echo "Tous les modèles compilent proprement."

# Lance la suite de tests (tests/run.sh). Filtre facultatif : make test T=report/
test:
	@bash tests/run.sh $(T)

# Met à jour les PDF et les aperçus PNG du README.
previews: all
	@mkdir -p docs/pdf docs/previews
	cp resume/build/main.pdf docs/pdf/resume.pdf
	cp report/build/main.pdf docs/pdf/report.pdf
	cp report-partner/build/main.pdf docs/pdf/report-partner.pdf
	cp slides/build/main.pdf docs/pdf/slides.pdf
	pdftoppm -png -r 60 -f 1 -l 1 -singlefile docs/pdf/resume.pdf docs/previews/resume
	pdftoppm -png -r 50 -f 1 -l 1 -singlefile docs/pdf/report.pdf docs/previews/report-cover
	pdftoppm -png -r 50 -f 3 -l 3 -singlefile docs/pdf/report.pdf docs/previews/report-page
	pdftoppm -png -r 50 -f 1 -l 1 -singlefile docs/pdf/report-partner.pdf docs/previews/report-partner-cover
	pdftoppm -png -r 50 -f 9 -l 9 -singlefile docs/pdf/report-partner.pdf docs/previews/report-partner-page
	pdftoppm -png -r 50 -f 1 -l 1 -singlefile docs/pdf/slides.pdf docs/previews/slides-cover
	pdftoppm -png -r 50 -f 4 -l 4 -singlefile docs/pdf/slides.pdf docs/previews/slides-frame

clean:
	rm -rf build resume/build report/build report-partner/build slides/build
