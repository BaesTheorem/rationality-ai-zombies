# Two-volume hardcover, 6 x 9 in

A print layout of the book for a cloth hardcover with a dust jacket. The text
comes from the same source files as the upstream PDFs. The page design is new.

Lulu prints a 6 x 9 in hardcover with a dust jacket up to 800 pages. The book
has approximately 1,480 pages at those dimensions. Thus the layout has two
volumes.

| Volume | Books | Pages |
| --- | --- | --- |
| I | Map and Territory, How to Actually Change Your Mind, The Machine in the Ghost | 688 to 700 |
| II | Mere Reality, Mere Goodness, Becoming Stronger | 778 to 784 |

Each type design has a different page count. LuaLaTeX sets the two volumes as
one document, and the page numbers continue from Volume I into Volume II. Thus
the text of one volume can refer to a page of the other volume.

## Status

The design is not complete. The class has three type designs and the jacket
has three styles. `DESIGN.md` will record the one that stays, and the others
will go.

| Type design | Body type | Volume I | Volume II |
| --- | --- | --- | --- |
| `garamond` | EB Garamond 11/13.2 pt | 700 | 784 |
| `charter` | XCharter 9.5/13.2 pt, Fira Sans headings | 688 | 778 |
| `libertinus` | Libertinus Serif 10.3/13.2 pt | 692 | 784 |

Jacket styles: `letters` (navy, the part letters A to Z), `stones` (the e-book
cover by Tim Woolley) and `bayes` (white, Bayes's Theorem).

## Files

- `razbook.cls`: the book class. It replaces `macros.tex` and the preamble of
  the upstream primary files.
- `razbook.lua`: line-break functions for long dashes and monospace text.
- `raz-hardcover.tex`: the primary file for the two volumes.
- `jacket/`: the dust jacket (TikZ), one style file for each jacket style.
- `../bin/build-hardcover`, `../bin/build-jacket`, `../bin/check-text`.

## Requirements

- LuaLaTeX from TeX Live 2026. TinyTeX is sufficient with these packages
  added: `memoir microtype xurl etoolbox xcolor pgf booktabs lualatex-math
  ebgaramond garamond-math xcharter xcharter-math fira inconsolata
  libertinus-fonts montserrat babel-english hyphen-english chngcntr`.
- poppler (`pdfinfo`, `pdffonts`, `pdftotext`, `pdftoppm`), `qpdf`,
  ImageMagick and Python 3.

The scripts add `~/Library/TinyTeX/bin/universal-darwin` to the path when that
folder is there.

## Build

The scripts work from all folders.

    bin/build-hardcover garamond     # build/hardcover-garamond/rationality-vol1.pdf, -vol2.pdf
    bin/check-text garamond          # compare the text with the upstream layout
    bin/build-jacket letters 1 700   # style, volume, page count of that volume

`bin/build-hardcover` runs LuaLaTeX until the page numbers are stable, divides
the PDF at the volume marks, and then checks the result:

- each volume has 24 to 800 pages, and the page count is an even number
- each page is 432 x 648 pt
- all fonts are embedded
- the log has no LaTeX error, no cross-reference without a target and no
  missing character
- no line is more than 2 pt wider than the type area

`bin/build-jacket` gets Lulu's cover template for the page count, reads the
spine width from it, and checks that the jacket PDF has the dimensions of the
template. Give it `1` as a fifth argument to show the fold lines and the safe
areas.

## Text check

`bin/check-text` builds the upstream one-column PDF from the same source and
compares it with the two volumes. It reads each PDF with `pdftotext`, without
the running heads and the page numbers, and counts each letter and digit. The
counts must be the same. The check finds text that the class drops or prints
two times, and characters that it prints incorrectly.

The check expects these differences:

- the words "Part" and "Chapter" in the upstream headings, and "Book" in the
  hardcover headings
- the page numbers that `\pageref` prints, which the check reads from the two
  `.aux` files

Result for each of the three designs: the upstream layout and the two volumes
show the same 2.3 million letters and digits. With one page left out
(`--omit-page 400`), the check fails and shows the letters that are missing.

## Differences from the upstream layout

- Two volumes, each with its own title pages and contents. The contents of a
  volume end with the Books and the parts of the other volume.
- The Preface and "Biases: An Introduction" come before Book I in Volume I.
  The bibliography is at the end of Volume II.
- Each Book and each lettered part starts with a divider page, and each essay
  starts on a new page.
- An image that is the only item in its paragraph is in the center of the
  line.
- The pages print in black only. The six words that the source prints in
  color (the Stroop examples) are gray.
- A word next to a long dash can hyphenate, and a line can end after the dash.
- One display in "A Technical Explanation of Technical Explanation" uses its
  two-line version (`\whennarrow`), because the one-line version is wider
  than the type area.
- The author note and the cover credit of the upstream front matter are not in
  the two volumes. They belong on the jacket.

The source files have four small changes. The first three do not change the
upstream output:

- `front.tex` gets the Preface and the introduction from `front_text.tex`.
- `macros.tex` has the new `\whennarrow`.
- One display in `mere_reality.tex` uses `\whennarrow`.
- Four characters that the upstream layout could not print are TeX commands
  (one copyright sign, two en dashes, one apostrophe). This change corrects
  the upstream output.

## Lulu

Measured on 2026-12-16 and 2026-12-17 through Lulu's public price API and
cover template API.

- Binding: hardcover, linen wrap with dust jacket, US Trade 6 x 9 in, 24 to
  800 pages.
- Pages: black and white standard print on 60# paper, cream or white.
- Print cost: $14.99 plus $0.025 for each page. 700 pages cost $32.49 and
  784 pages cost $34.59, before shipping.
- Spine width: 1.875 in at 700 pages, 2.0 in at 778 pages, 2.056 in at 784
  pages.
- Jacket, from left to right: 0.25 in bleed, 3.375 in back flap, 6.25 in back
  cover, spine, 6.25 in front cover, 3.375 in front flap, 0.25 in bleed. The
  height is 9.75 in with the bleed.
- Linen colors: black, forest, gray, navy, red, tan.
- Foil stamp for the text on the spine: gold, white or black.

The license is CC BY-NC-SA 3.0, so set the Lulu project to private and do not
sell copies.

## Open items

- Select the type design and the jacket style, then write `DESIGN.md`.
- Read the proof for widows, orphans and page breaks near images.
- Two photographs print at 85 and 107 ppi (PDF page 530 of Volume I and PDF
  page 68 of Volume II in the `garamond` design). The other 33 images print
  at 162 ppi or more.
- `libertinus` only: one line is 6 pt too wide, and the essay number in the
  outer margin is in Lulu's 0.5 in safety margin on left pages.
- Put the author note of the upstream front matter on the back flap.
- Find the maximum length of the foil text on the spine in Lulu's cover
  step.
- Write the procedure to get printed copies from Lulu after the first proof
  copy.
