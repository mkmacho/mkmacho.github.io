.PHONY: all cv social-card site preview check clean

all: cv site

# The reviewed PDF is a public export, never rebuilt from private sources here.
cv:
	test -s assets/miguel-camacho-horvitz-cv.pdf

SOCIAL_CARD_FONT ?= $(shell if test -f /System/Library/Fonts/Supplemental/Arial.ttf; then echo /System/Library/Fonts/Supplemental/Arial.ttf; else echo DejaVu-Sans; fi)

social-card:
	magick -font "$(SOCIAL_CARD_FONT)" -background none assets/social-card.svg assets/social-card.png

site:
	quarto render

preview:
	quarto preview

check: all
	./scripts/check-site.sh

clean:
	rm -rf _site .quarto cv/build
