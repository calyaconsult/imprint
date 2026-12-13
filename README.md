# Imprint Pipeline

A lightweight, template-driven pipeline that turns a Markdown manuscript into a print-ready interior PDF. It needs two small programs and no LaTeX, Python environment or Docker.

```
manuscript.md  ──Pandoc──▶  body.typ  ──Typst + template──▶  interior.pdf
metadata.yaml ───────────────────────────────▲
```

You write in Markdown. Layout lives in one template. Trim size, margins, font and language are set per book in a small YAML file, so the same template serves different books and printers.

> **Status: phase 1.** Built for plain-text nonfiction and fiction without math or complex apparatus. Tested on a short sample book; a printed proof has not been checked yet. See [Limitations](#limitations).

## Requirements

| Tool | Purpose | Tested version |
|---|---|---|
| [Pandoc](https://pandoc.org/installing.html) | Converts Markdown to Typst | 3.1.3 |
| [Typst](https://github.com/typst/typst/releases) | Typesets the PDF | 0.15.1 |

Both are single programs available as downloads or through common package managers. Make sure `pandoc` and `typst` are on your `PATH`.

Optional: [poppler](https://poppler.freedesktop.org/) (`pdfinfo`, `pdffonts`) for `preflight.sh`.

## Quick start

```bash
./build.sh book-001-careful-work
```

The PDF appears at `books/book-001-careful-work/output/interior.pdf`.

On Windows, use Git Bash to run `build.sh`, or try `build.bat book-001-careful-work` (written from the shell script but **untested**).

## Repository layout

```
.
├── build.sh               # Markdown -> PDF for one book
├── build.bat              # Windows equivalent (untested)
├── preflight.sh           # optional PDF checks (needs poppler)
├── templates/
│   ├── interior.typ       # all layout rules
│   └── main.typ           # entry file used by the build scripts
├── docs/
│   ├── supported-subset.md  # which Markdown features are allowed
│   ├── style-sheet.md       # house style template
│   └── error-log.md         # log of mistakes and where they were caught
└── books/
    └── book-001-careful-work/
        ├── manuscript.md    # the single source of truth
        ├── metadata.yaml    # title, author, trim size, language, ...
        ├── images/
        └── output/          # generated PDFs (not edited by hand)
```

`books/<book>/body.typ` is generated on every build. Both it and `output/` are listed in `.gitignore`.

## Adding a new book

1. Copy `books/book-001-careful-work/` to a new folder, for example `books/book-002-title/`.
2. Replace `manuscript.md`, edit `metadata.yaml`, and put images in `images/`.
3. Run `./build.sh book-002-title`.

## Metadata reference

Set in `books/<book>/metadata.yaml`:

| Field | Meaning |
|---|---|
| `title`, `subtitle`, `author` | Used on the title page, running heads and PDF properties |
| `publisher`, `year`, `isbn` | Used on the copyright page |
| `language` | `en`, `de`, `fr`, ... Controls hyphenation and quotation-mark style |
| `trim_width`, `trim_height` | Page size in mm (default A5: 148 × 210) |
| `margin_inner`, `margin_outer`, `margin_top`, `margin_bottom` | Margins in mm |
| `font`, `font_size` | Font family and size in pt. The default, Libertinus Serif, is bundled with Typst |

## Writing the manuscript

The manuscript uses [Pandoc Markdown](https://pandoc.org/MANUAL.html#pandocs-markdown), restricted to the subset in [`docs/supported-subset.md`](docs/supported-subset.md). In short:

- `# Title` starts a chapter (right-hand page, numbered automatically); `## Title` is a section
- type quotes, apostrophes and dashes plainly (`"`, `'`, `---`); Typst localizes them per `language`
- `> quote` for epigraphs and block quotes, with the attribution as the last paragraph
- a line containing `---` is a scene break
- footnotes, simple lists, simple tables and images with captions are supported

## How it works

1. `build.sh` runs Pandoc to convert `manuscript.md` into `body.typ`.
2. Typst compiles `templates/main.typ`, which reads `metadata.yaml`, applies `templates/interior.typ`, and includes `body.typ`.
3. The build uses `--ignore-system-fonts`, so the same input gives the same PDF on every machine.

The template produces: half title, title page, copyright page, contents, then chapters opening on recto pages with running heads, page numbers, and deliberately blank versos where needed.

## Preflight

```bash
./preflight.sh books/book-001-careful-work/output/interior.pdf [width_mm height_mm]
```

Checks trim size, even page count and font embedding. It does **not** check printer-specific requirements; always upload to your printer's own validator as well.

## Limitations

- **No PDF/X.** Typst 0.15.1 can write standard PDF and PDF/A (`--pdf-standard`), but not PDF/X. If your printer requires PDF/X, plan a conversion step (for example with Ghostscript) or check whether a plain PDF with embedded fonts is accepted.
- **No bleed, no color management.** Suitable for text-only interiors; full-page or bleed images are not supported yet.
- **No cover.** A cover template (with spine-width calculation from the printer's calculator) is not included yet.
- **Not supported yet:** math, multi-level lists, cross-references, index, poetry line blocks, headings below level 2.
- **Layout is basic.** Tables do not split across pages, which can leave gaps; widows and orphans may need manual review on real manuscripts.
- **Always order a physical proof** before printing a run.

## Roadmap

- [ ] Cover template with spine-width parameter
- [ ] Proof copy through the target printer, then adjust the template
- [ ] Preflight against specific printer specifications
- [ ] Intake step for `.docx` manuscripts (Pandoc conversion plus cleanup checklist)
- [ ] Support for illustrated books and poetry

