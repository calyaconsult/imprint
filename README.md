# Imprint pipeline (phase 1)

Needs two programs on your PATH: `pandoc` and `typst` (each a single download, no dependencies).

    ./build.sh book-001-careful-work        (Windows: build.bat book-001-careful-work, untested)
    ./preflight.sh books/book-001-careful-work/output/interior.pdf    (optional, needs poppler)

Edit only `books/<book>/manuscript.md` and `metadata.yaml`. Everything in `output/` and `body.typ` is generated.
Layout lives in `templates/interior.typ`. Trim size, margins, font and size are set per book in metadata.yaml.
