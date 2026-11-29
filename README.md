# Miguel Camacho Horvitz — research website

A small, application-focused academic website built with [Quarto](https://quarto.org). The site is a deliberately curated public export: it is not connected to, generated from, or allowed to crawl private resources.

## Local workflow

Requirements: Quarto 1.6 or later and Python 3 for the lightweight link/content checks.

```bash
make all       # check the reviewed CV exists and build the website
make preview   # open a local live preview
make check     # rebuild, then run local checks
```

The generated website lives in `_site/` and is intentionally ignored by Git. The reviewed public CV export at `assets/miguel-camacho-horvitz-cv.pdf` is committed so every rendered site has a stable download.

To regenerate the social preview, run `make social-card` (requires ImageMagick). The font defaults to macOS Arial or DejaVu Sans; override it with `make social-card SOCIAL_CARD_FONT=/path/to/font.ttf` if needed.

## Updating the CV

The PDF in `assets/miguel-camacho-horvitz-cv.pdf` is the authoritative public CV. Replace it only with a reviewed export, checking text, links, metadata, and layout for public suitability. Keep private source material outside this repository. Update `cv.qmd` to match the export and its revision date, then run `make check`. Neither the local build nor GitHub Actions regenerates the PDF. The legacy LaTeX source is not the current CV.

## Content map

The thesis download paths remain stable. The current local paper and supplement
are the corrected 29 November 2026 documents built from the canonical
`inequality-measurement-chile` repository. For future updates, rebuild and verify
both documents there, copy the two reviewed PDFs into `assets/`, update the
revision label in `research.qmd`, and run `make check`. Verify that the PDFs in
`_site/assets/` have the same hashes as the reviewed source outputs. A local
build does not publish the changes; deployment follows the workflow below.

- `index.qmd`: first-impression profile and selected work
- `research.qmd`: research agenda and contribution-labelled outputs
- `software.qmd`: open-source research software and replications
- `cv.qmd`: accessible HTML CV and PDF download
- `cv/miguel-camacho-horvitz-cv.tex`: legacy CV source, retained for history; not used by the build
- `assets/profile.jpg`: profile picture (large, ~3MB)
- `assets/profile-small.jpg`: profile picture (small, ~500KB)
- `photo-diary.qmd`: personal photo-diary page
- `assets/photo-diary/`: public photos used on that page
- `assets/robust-inference-weak-instruments.pdf`: co-authored methods paper linked from the research page
- `assets/addressing-enduring-gender-gap-chilean-labour-market.pdf`: co-authored policy note linked from the research page
- `assets/camacho-did-inequality-fall-in-chile.pdf`: current thesis paper
- `assets/camacho-did-inequality-fall-in-chile-supplement.pdf`: technical supplement to the thesis paper
- `assets/social-card.svg`: editable social-preview artwork (`make social-card` regenerates the PNG)
- `styles.scss`: design system and responsive rules
- `.github/workflows/publish.yml`: GitHub Pages build and deployment


## Adding photos to the diary

Put web-ready images in `assets/photo-diary/`. Copy an image into that folder, give it a simple descriptive filename (for example `2026-08-mulanje-sunrise.jpg`), then add one entry to the `photo-diary.qmd` gallery. Each entry has an image, meaningful alternative text, and a caption directly underneath it:

```markdown
<figure class="diary-entry">
<img src="assets/photo-diary/2026-08-mulanje-sunrise.jpg" alt="Sun rising behind Mount Mulanje">
<figcaption>Mount Mulanje, Malawi · August 2026</figcaption>
</figure>
```

Keep photos to about 1600 pixels on the long edge and, when possible, below 1 MB. Remove location metadata for images that reveal a private home or sensitive location. Then run `make check`, commit the image and `photo-diary.qmd`, and push `main`; GitHub Pages will publish the update.

You can also upload through GitHub’s website: open the repository, navigate to `assets/photo-diary/`, choose **Add file → Upload files**, then edit `photo-diary.qmd` in the browser to add the matching caption block. Only upload images you are comfortable making public.

## Public-data boundary

Before any public release, review every staged file. Never copy private profile YAML, campaign trackers, transcripts, references, application materials, raw Vault sources, phone numbers, home addresses, restricted-data details, or unpublished coauthor material into this repository. Confirm that co-authors are comfortable with any joint manuscript before publishing it. The public CV intentionally omits private information (e.g. phone number). The email address is included because it was already configured as the contact address in this website repository. Remove it from `_quarto.yml`, the QMD files, and the CV source if that is no longer intended for public use.

## Deployment

The repository’s workflow renders the site and deploys it to GitHub Pages after each push to `main`. If Pages ever needs to be reconfigured:

1. In the repository on GitHub, open **Settings → Pages**.
2. Under **Build and deployment**, choose **GitHub Actions**.
3. Push `main` or run the **Publish website** workflow manually.
4. Verify the public site, CV download, and external links.

This repository and its GitHub Pages site are public. Treat every committed file and linked asset as publicly disclosed.
