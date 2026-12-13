// Interior template. Everything book-specific comes from metadata.yaml.
// Functions below are also what Pandoc's Typst output expects to exist.

#let horizontalrule = {
  v(1em)
  align(center)[#text(tracking: 0.4em)[\* \* \*]]
  v(1em)
}

#let blockquote(body) = pad(left: 1.4em, right: 1em, top: 0.4em, bottom: 0.9em, {
  set par(first-line-indent: 0pt)
  text(size: 0.95em, style: "italic", body)
})

#let book(meta: none, body) = {
  let mm(x) = x * 1mm
  set document(title: meta.title, author: meta.author)
  set text(font: meta.font, size: meta.font_size * 1pt, lang: meta.language, hyphenate: true)
  set par(justify: true, leading: 0.62em, spacing: 0.62em, first-line-indent: 1.2em)

  // Page setup. Header/footer stay empty until the <main-start> marker (first chapter page).
  let main_start() = {
    let m = query(<main-start>)
    if m.len() == 0 { none } else { m.first().location().page() }
  }
  // A page is a deliberate blank verso if the next page opens a chapter and this one has no content marker.
  let is_blank(p) = {
    let next_opens = query(heading.where(level: 1)).any(h => h.location().page() == p + 1)
    next_opens and not query(<pre-chapter>).any(m => m.location().page() == p)
  }
  set page(
    width: mm(meta.trim_width), height: mm(meta.trim_height),
    margin: (inside: mm(meta.margin_inner), outside: mm(meta.margin_outer),
             top: mm(meta.margin_top), bottom: mm(meta.margin_bottom)),
    header: context {
      let p = here().page()
      let ms = main_start()
      if ms == none or p < ms { return none }
      let opening = query(heading.where(level: 1)).any(h => h.location().page() == p)
      if opening { return none }
      if is_blank(p) { return none }
      set text(size: 0.85em, style: "italic")
      if calc.even(counter(page).get().first()) { align(left)[#meta.author] }
      else { align(right)[#meta.title] }
    },
    footer: context {
      let ms = main_start()
      if ms == none or here().page() < ms or is_blank(here().page()) { return none }
      align(center, text(size: 0.9em, counter(page).display("1")))
    },
  )

  // ---- front matter ----
  // half title (recto), blank verso
  align(center + horizon)[#text(size: 1.6em)[#meta.title]]
  pagebreak()
  pagebreak()
  // title page
  align(center)[
    #v(22%)
    #text(size: 2.4em, weight: "bold")[#meta.title]
    #v(0.6em)
    #text(size: 1.3em, style: "italic")[#meta.subtitle]
    #v(3em)
    #text(size: 1.2em)[#meta.author]
    #v(1fr)
    #text(size: 0.9em)[#meta.publisher]
  ]
  pagebreak()
  // copyright page (verso)
  set par(first-line-indent: 0pt)
  align(bottom)[
    #set text(size: 0.85em)
    #meta.title \
    © #meta.year #meta.author \
    Published by #meta.publisher \
    ISBN #meta.isbn \
    #v(0.6em)
    All rights reserved.
  ]
  pagebreak()
  // table of contents (recto)
  {
    show heading: it => { align(center)[#text(size: 1.4em, weight: "bold")[#it.body]]; v(1.5em) }
    heading(level: 1, numbering: none, outlined: false)[Contents]
    show outline.entry: it => { v(0.4em); it }
    outline(title: none, depth: 1)
  }
  set par(first-line-indent: 1.2em)

  // ---- main matter ----
  pagebreak(to: "odd")
  [#metadata(none) <main-start>]
  counter(page).update(1)
  set heading(numbering: "1")

  show heading.where(level: 1): it => {
    [#metadata(none) <pre-chapter>]   // marks the last page that has real content
    pagebreak(to: "odd", weak: true)
    set par(first-line-indent: 0pt, justify: false)
    set text(hyphenate: false)
    v(18%)
    align(center)[
      #if it.numbering != none [
        #text(size: 0.9em, tracking: 0.15em)[#upper[Chapter #counter(heading).display()]] \
      ]
      #v(0.5em)
      #text(size: 1.7em, weight: "bold")[#it.body]
    ]
    v(2.5em)
  }
  show heading.where(level: 2): it => {
    set par(first-line-indent: 0pt)
    v(1.2em); text(size: 1.1em, weight: "bold", it.body); v(0.5em)
  }
  set list(indent: 1.2em, body-indent: 0.6em, spacing: 0.55em)
  set enum(indent: 1.2em, body-indent: 0.6em, spacing: 0.55em)
  show list: set block(above: 0.8em, below: 0.8em)
  show enum: set block(above: 0.8em, below: 0.8em)
  set table(stroke: 0.4pt + luma(120), inset: 5pt)
  show table: it => block(breakable: false, above: 1em, below: 1em, it)
  show footnote.entry: set text(size: 0.85em)
  show figure.caption: set text(size: 0.9em)
  show figure: set block(breakable: false, above: 1.4em, below: 1.4em)

  body
}
