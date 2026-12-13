# Supported Markdown subset (phase 1)

Dialect: Pandoc Markdown. Anything not listed here is out of scope and is flagged at intake.

| Element | How to write it | Notes |
|---|---|---|
| Chapter | `# Title` | Starts on a right-hand page, numbered automatically |
| Section | `## Title` | Level 3 and deeper: not supported yet |
| Emphasis | `*italic*`, `**bold**` | |
| Quotes, apostrophes, dashes | Type them plainly: `"..."`, `'`, `---` | Typst localises quote style per `language` in metadata.yaml |
| Epigraph / block quote | `> text`, last paragraph = attribution | Same style for both |
| Scene break | a line with `---` | Rendered as * * * |
| Footnote | `text[^1]` and `[^1]: note` | |
| Lists | `*` bullets, `1.` numbers | One level only |
| Image | `![Caption](images/file.png){width=80%}` | Grayscale or CMYK-converted, 300 dpi at final size |
| Simple table | pipe table | Must fit on one page |

Not supported yet: math, multi-level lists, cross-references, index, poetry line blocks, side notes, full-page or bleed images.
