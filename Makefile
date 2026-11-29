.PHONY: all examples resume.pdf resume-en.pdf fonts clean

XELATEX ?= xelatex
KPSEWHICH ?= kpsewhich
CV_DIR = lafadev
ROBOTO_FONTS = $(addprefix Roboto-,$(addsuffix .otf,Regular Italic Bold BoldItalic Thin ThinItalic Medium MediumItalic))
SOURCE_SANS_FONTS = $(addprefix SourceSansPro-,$(addsuffix .otf,Regular RegularIt Bold BoldIt Light LightIt Semibold SemiboldIt))

all: resume.pdf resume-en.pdf

examples: all

resume.pdf resume-en.pdf: %.pdf: fonts
	cd $(CV_DIR) && TEXINPUTS=..: $(XELATEX) -interaction=nonstopmode -halt-on-error -file-line-error $*.tex
	cd $(CV_DIR) && TEXINPUTS=..: $(XELATEX) -interaction=nonstopmode -halt-on-error -file-line-error $*.tex

fonts:
	@command -v $(KPSEWHICH) >/dev/null || { printf '%s\n' 'TeX Live is required. See README.md.' >&2; exit 1; }
	@mkdir -p $(CV_DIR)/fonts
	@set -e; for font in $(ROBOTO_FONTS) $(SOURCE_SANS_FONTS) FontAwesome.otf; do \
		target="$(CV_DIR)/fonts/$$font"; \
		if [ -f "$$target" ]; then continue; fi; \
		source=$$($(KPSEWHICH) "$$font") || { printf 'Missing font %s. Install texlive-fontsextra.\n' "$$font" >&2; exit 1; }; \
		ln -sfn "$$source" "$$target"; \
	done

clean:
	rm -f $(foreach name,resume resume-en,$(addprefix $(CV_DIR)/$(name),.aux .log .out))
