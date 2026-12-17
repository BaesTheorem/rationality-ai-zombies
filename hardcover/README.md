# One-volume hardcover, US Letter

A print layout of the book for a cloth hardcover with a dust jacket. The text
comes from the same source files as the upstream PDFs. The page design is new,
and `DESIGN.md` records it.

Lulu prints a hardcover with a dust jacket up to 800 pages. At 6 x 9 in the
book has approximately 1,480 pages. Thus this layout uses the 8.5 x 11 in page
of the upstream paperback, in two columns: 604 pages in one volume.

## Files

- `razbook.cls`: the book class. It replaces `macros.tex` and the preamble of
  the upstream primary files.
- `razbook.lua`: line-break functions for long dashes and monospace text.
- `raz-hardcover.tex`: the primary file.
- `jacket/jacket.tex`: the dust jacket (TikZ), with the e-book cover by Tim
  Woolley on the front.
- `DESIGN.md`: the type, the page, the jacket and the binding.
- `../bin/build-hardcover`, `../bin/build-jacket`, `../bin/check-text`.

## Requirements

- LuaLaTeX from TeX Live 2026. TinyTeX is sufficient with these packages
  added: `memoir microtype xurl etoolbox xcolor pgf booktabs lualatex-math
  ebgaramond garamond-math fira inconsolata montserrat babel-english
  hyphen-english chngcntr`.
- poppler (`pdfinfo`, `pdffonts`, `pdftotext`, `pdftoppm`), `qpdf` and
  Python 3.

The scripts add `~/Library/TinyTeX/bin/universal-darwin` to the path when that
folder is there.

## Build

The scripts work from all folders.

    bin/build-hardcover      # build/hardcover/rationality.pdf
    bin/check-text           # compare the text with the upstream layout
    bin/build-jacket 604     # page count of the interior; build/jacket/jacket.pdf

`bin/build-hardcover` runs LuaLaTeX until the page numbers are stable and then
checks the result:

- the PDF has 24 to 800 pages, and the page count is an even number
- each page is 612 x 792 pt
- all fonts are embedded
- the log has no LaTeX error, no cross-reference without a target and no
  missing character
- no line is more than 2 pt wider than its column

`bin/build-jacket` gets Lulu's cover template for the page count, reads the
spine width from it, and checks that the jacket PDF has the dimensions of the
template. Give it `1` as a second argument to show the fold lines and the safe
areas.

## Text check

`bin/check-text` builds the upstream two-column PDF from the same source and
compares it with the hardcover PDF. It reads each PDF with `pdftotext`, without
the running heads and the page numbers, and counts each letter and digit. The
counts must be the same. The check finds text that the class drops or prints
two times, and characters that it prints incorrectly.

The check expects these differences:

- the words "Part" and "Chapter" in the upstream headings, and "Book" in the
  hardcover headings
- the page numbers that `\pageref` prints, which the check reads from the two
  `.aux` files

Result: the two layouts show the same 2.3 million letters and digits. With one
page left out (`--omit-page 300`), the check fails and shows the letters that
are missing.

## Differences from the upstream two-column layout

- The contents start with one page that shows the 26 part letters in six rows,
  one row for each Book, with the first page of each part. The full list
  follows in two columns.
- Each Book starts with a divider on a right page. Each lettered part starts
  on a new page with its letter across the two columns.
- An essay starts in the column where the essay before it ends, when nine
  lines remain there.
- An image that is the only item in its paragraph is in the center of the
  column.
- The pages print in black only. The six words that the source prints in
  color (the Stroop examples) are gray.
- A word next to a long dash can hyphenate, and a line can end after the dash.
- The author note of the upstream front matter is on the back flap of the
  jacket. The cover credit is on the copyright page and on the back flap.

The source files have these small changes:

- `front.tex` gets the Preface and the introduction from `front_text.tex`.
- `macros.tex` has `\whennarrow`, which is the same as `\whencolumns`.
- Three long formulas can break at a line end (`\allowbreak`).
- Four characters that the upstream layout could not print are TeX commands
  (one copyright sign, two en dashes, one apostrophe).

## Lulu

Measured on 2026-12-17 through Lulu's public price API and cover template API.

- Binding: hardcover, linen wrap with dust jacket, US Letter 8.5 x 11 in, 24
  to 800 pages.
- Pages: black and white standard print on 60# paper, cream or white.
- Print cost: $38.53 for 604 pages, before shipping.
- Spine width: 1.625 in at 604 pages.
- Jacket, from left to right: 0.25 in bleed, 3.375 in back flap, 8.75 in back
  cover, spine, 8.75 in front cover, 3.375 in front flap, 0.25 in bleed. The
  height is 11.75 in with the bleed.
- Linen colors: black, forest, gray, navy, red, tan.
- Foil stamp for the text on the spine: gold, white or black.

The license is CC BY-NC-SA 3.0, so set the Lulu project to private and do not
sell copies.

## Order a copy from Lulu

These steps come from Lulu's help pages and from the measurements above. No
order has confirmed them, and the names in Lulu's form can be different.

1. Build the two files and make sure that all checks show `ok`:

       bin/build-hardcover
       bin/check-text
       bin/build-jacket 604

   If the page count is not 604, give `bin/build-jacket` the new count. The
   spine width changes with the page count.
2. Sign in at <https://www.lulu.com> and start a new print book project.
3. On the start page, enter the title "Rationality: From AI to Zombies".
   Select the goal that prints the book for you only (not the one that sells
   it), so that the project stays private.
4. On the copyright step, enter the author "Eliezer Yudkowsky". Select the
   Creative Commons license Attribution-NonCommercial-ShareAlike. The book
   needs no ISBN.
5. Upload `build/hardcover/rationality.pdf` as the interior. Lulu shows the
   page count: it must be 604.
6. Select these book options:
   - size: US Letter (8.5 x 11 in)
   - interior color: black and white, standard
   - paper: 60# cream
   - binding: hardcover, linen wrap with dust jacket
   - linen: black
   - foil stamp: gold
7. Enter the foil text for the spine when the form asks for it, for example
   "RATIONALITY" and "YUDKOWSKY".
8. In the cover step, select the upload of one cover file and upload
   `build/jacket/jacket.pdf`. Lulu must show a spine width of 1.625 in and
   must accept the dimensions (26.375 x 11.75 in).
9. Examine Lulu's preview of the interior and the jacket. Make sure that no
   text is cut off at an edge or a fold.
10. Complete the project, then order one copy as a proof. Read the proof
    before you order more copies.

Lulu can show a warning for small type or for image resolution. The jacket art
has 255 ppi, which is less than the 300 ppi that Lulu recommends.

## Open items

- Read the proof for widows, orphans, column ends of unequal height and page
  breaks near images.
- The front image of the jacket prints at 255 ppi.
- Find the maximum length of the foil text on the spine in Lulu's cover
  step.
- Correct the order steps after the first order.
