// Book-style typesetting for the notes: Computer Modern body, bold sans
// headings, bold run-in labels with italic statements, and dotted-leader
// contents pages. Apply with `#show: book` in main.typ.

// ───────────────────────── Fonts ─────────────────────────

#let serif = "New Computer Modern" // bundled with Typst
// Helvetica-style sans for headings; the first installed family is used.
#let sans = ("Liberation Sans", "DejaVu Sans")

// ───────────────────────── Name parsing ─────────────────────────

#let _space = [ ].func()
#let _seq = [a *b*].func()

// Plain-text version of some content (used for sorting).
#let _plain(c) = {
  if type(c) == str { return c }
  if c.func() == _space { return " " }
  if c.has("text") { return c.text }
  if c.has("children") {
    let parts = c.children.map(_plain)
    return if parts.len() == 0 { "" } else { parts.join() }
  }
  if c.has("body") { return _plain(c.body) }
  if c.has("base") { return _plain(c.base) }
  ""
}

// [2.3 — Dimension Theorem] → (num: "2.3", title: [Dimension Theorem]).
#let _split-name(name) = {
  let kids = if type(name) == str { (text(name),) } else if name.func() == _seq { name.children } else { (name,) }
  let pre = ""
  for (i, k) in kids.enumerate() {
    if k.func() == text {
      let t = k.text
      let p = t.position("—")
      if p != none {
        let after = t.slice(p + "—".len()).trim(at: start)
        let rest = kids.slice(i + 1)
        let title = if after == "" {
          while rest.len() > 0 and rest.first().func() == _space { rest = rest.slice(1) }
          rest.join()
        } else { ((text(after),) + rest).join() }
        return (num: (pre + t.slice(0, p)).trim(), title: title)
      }
      pre += t
    } else if k.func() == _space {
      pre += " "
    } else {
      break
    }
  }
  (num: none, title: name)
}

// Number, corollary/lemma index, and title of a result.
//   [1.10 Cor. 2 — …] → (index: "2", number: "1.10", base: "Theorem")
//   [§6.3 Lemma 2 Cor. — …] → (index: "", number: "2", base: "Lemma")
#let _parts(kind, name) = {
  let sp = _split-name(name)
  let index = ""
  let number = ""
  let base = "Theorem"
  if sp.num != none {
    // Section prefixes like "§4.2" are redundant under the section heading.
    let n = sp.num.replace(regex("^§\s*\d+\.\d+\s*"), "")
    if kind == "Corollary" and n.contains("Cor.") {
      let bits = n.split("Cor.")
      number = bits.at(0).trim()
      index = bits.at(1).trim()
    } else if kind == "Lemma" {
      index = n.replace("Lemma", "").trim()
    } else {
      number = n
    }
    if number.starts-with("Lemma") {
      base = "Lemma"
      number = number.replace("Lemma", "").trim()
    }
  }
  (index: index, number: number, base: base, title: sp.title)
}

// Heading [1.2 Vector Spaces] → (num: "1.2", title: [Vector Spaces]).
#let _num-title(body) = {
  let kids = if body.func() == _seq { body.children } else { (body,) }
  if kids.len() > 0 and kids.first().func() == text {
    let m = kids.first().text.match(regex("^(\d+(?:\.\d+)?)\s*(.*)$"))
    if m != none {
      let first = m.captures.at(1)
      let rest = kids.slice(1)
      let title = if first == "" {
        while rest.len() > 0 and rest.first().func() == _space { rest = rest.slice(1) }
        rest.join()
      } else { ((text(first),) + rest).join() }
      return (num: m.captures.at(0), title: title)
    }
  }
  (num: none, title: body)
}

#let _page(loc) = {
  let style = loc.page-numbering()
  let c = counter(page).at(loc)
  if style == none { str(c.first()) } else { numbering(style, ..c) }
}

#let _leader(fill: black) = box(width: 1fr, repeat(gap: 0.55em, text(fill: fill)[.]))

// ───────────────────────── Note environments ─────────────────────────

#let _label(kind, p) = {
  if kind == "Theorem" { "Theorem " + p.number }
  else if kind == "Corollary" or kind == "Lemma" {
    kind + (if p.index != "" { " " + p.index } else { "" })
  } else { kind }
}

#let note-env(kind) = (name, body) => {
  let p = _parts(kind, name)
  let head = strong(_label(kind, p))
  if kind == "Corollary" and p.number != "" { head += [ to #p.base #p.number] }
  if p.title != none and p.title != [] { head += [ (#p.title)] }
  // Statements are italic, as in the book; in definitions the defined terms
  // (written _like this_) come out bold.
  let statement = {
    set text(style: "italic")
    if kind == "Definition" {
      show emph: it => strong(it.body)
      body
    } else { body }
  }
  block(width: 100%, above: 1.4em, below: 1.15em, breakable: true)[
    #metadata((kind: kind, name: name)) <note-env>
    #h(1.5em)#head. #statement
  ]
}

#let def = note-env("Definition")
#let thm = note-env("Theorem")
#let lemma = note-env("Lemma")
#let prop = note-env("Proposition")
#let cor = note-env("Corollary")

#let proof(body) = block(width: 100%, above: 0.9em, below: 1.3em)[
  #h(1.5em)_Proof._ #body #h(1fr) #sym.square.filled
]

#let notation(symbol, meaning: none) = {
  [#metadata((symbol: symbol, meaning: meaning)) <note-notation>]
  symbol
}

// ───────────────────────── Document style ─────────────────────────

#let book(doc) = {
  set text(font: serif, size: 11pt, lang: "en")
  set par(justify: true, leading: 0.6em, spacing: 0.9em)
  // List labels stay upright inside italic statements, like the book's (a), (b).
  set enum(numbering: n => text(style: "normal", numbering("(a)", n)), indent: 0.4em)

  // Hanging labels for lists like (VS 1) … (VS 8).
  show terms: it => pad(left: 1.5em, top: 0.2em, bottom: 0.2em, grid(
    columns: (auto, 1fr), column-gutter: 0.9em, row-gutter: 0.62em,
    ..it.children.map(i => (text(style: "normal", i.term), i.description)).flatten(),
  ))

  // Chapter: large bold sans number and title, on a new page.
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    let p = _num-title(it.body)
    v(0.6in)
    block(below: 2.4em, {
      set text(font: sans, weight: "bold")
      set par(justify: false)
      if p.num != none { text(size: 24pt, p.num) + h(0.55em) }
      text(size: 22pt, p.title)
    })
  }

  // Section: "1.2    VECTOR SPACES" in bold sans capitals.
  show heading.where(level: 2): it => {
    let p = _num-title(it.body)
    block(above: 2.1em, below: 1.2em, sticky: true, {
      set text(font: sans, weight: "bold", size: 11pt, tracking: 0.03em)
      set par(justify: false)
      if p.num != none { box(width: 3.4em, p.num) }
      upper(p.title)
    })
  }

  doc
}

// ───────────────────────── Collecting entries ─────────────────────────

// Chapters → sections → items, in document order.
#let _collect(target) = {
  let chapters = ()
  for m in query(selector(target).or(heading.where(outlined: true))) {
    if m.func() == heading and m.level == 1 {
      chapters.push((head: m, sections: ()))
      continue
    }
    if chapters.len() == 0 { chapters.push((head: none, sections: ())) }
    if m.func() == heading {
      chapters.at(-1).at("sections").push((head: m, items: ()))
      continue
    }
    if chapters.at(-1).at("sections").len() == 0 {
      chapters.at(-1).at("sections").push((head: none, items: ()))
    }
    chapters.at(-1).at("sections").at(-1).at("items").push(m)
  }
  chapters
}

// ───────────────────────── Contents ─────────────────────────

// Column positions, as in the book: chapter number | section number | title | page.
#let _c1 = 22pt
#let _c2 = 34pt

#let _toc-chapter(head) = {
  let p = _num-title(head.body)
  let loc = head.location()
  block(above: 1.9em, below: 1em, sticky: true, link(loc, {
    set text(font: sans, weight: "bold", size: 13pt)
    grid(columns: (_c1, 1fr, auto), if p.num != none { p.num }, p.title, _page(loc))
  }))
}

#let _toc-line(head, num: none, title: none) = {
  let loc = if type(head) == location { head } else { head.location() }
  let t = if title != none { title } else { _num-title(head.body).title }
  let n = if num != none { num } else if type(head) != location { _num-title(head.body).num }
  block(above: 0.62em, below: 0.62em, link(loc, grid(
    columns: (_c1, _c2, 1fr, 2.4em),
    [], if n != none { n }, [#t #_leader()], align(right, _page(loc)),
  )))
}

#let _toc-items(items) = {
  if items.len() == 0 { return }
  set text(size: 9.5pt)
  let cells = ()
  for m in items {
    let loc = m.location()
    let p = _parts(m.value.kind, m.value.name)
    let label = (
      "Definition": "Def.",
      "Theorem": "Thm.",
      "Corollary": "Cor." + (if p.index != "" { " " + p.index } else { "" }),
      "Lemma": "Lemma" + (if p.index != "" { " " + p.index } else { "" }),
      "Proposition": "Prop.",
    ).at(m.value.kind, default: m.value.kind)
    let number = if p.base == "Lemma" and p.number != "" { "L" + p.number } else { p.number }
    cells += (
      [],
      emph(label),
      number,
      link(loc)[#p.title #_leader(fill: luma(62%))],
      link(loc, align(right, _page(loc))),
    )
  }
  block(above: 0.35em, below: 0.75em, grid(
    columns: (_c1 + _c2, 3.6em, 2.6em, 1fr, 2.4em),
    row-gutter: 0.5em,
    ..cells,
  ))
}

// Book-style contents. Pass detailed: true to list every result under its section.
#let _contents(detailed: false, kinds: none) = context {
  let chapters = _collect(<note-env>)
  for ch in chapters {
    if ch.head != none { _toc-chapter(ch.head) }
    for s in ch.sections {
      if s.head != none { _toc-line(s.head) }
      if detailed {
        _toc-items(s.items.filter(m => kinds == none or m.value.kind in kinds))
      }
    }
  }
}

#let note-outline(kinds: none) = {
  [#heading(level: 1, outlined: false, bookmarked: true)[Contents] <contents>]
  context {
    _toc-line(locate(<detailed-contents>), title: [Detailed Contents])
    _toc-line(locate(<notation>), title: [Notation])
  }
  _contents()

  [#heading(level: 1, outlined: false, bookmarked: true)[Detailed Contents] <detailed-contents>]
  _contents(detailed: true, kinds: kinds)
}

// ───────────────────────── Index of definitions ─────────────────────────

// Alphabetical list of the current chapter's definitions; call at the end of a chapter.
#let definitions-index() = {
  heading(level: 2)[Index of Definitions]
  context {
    let chs = query(heading.where(level: 1, outlined: true).before(here()))
    if chs.len() == 0 { return }
    let defs = query(selector(<note-env>).after(chs.last().location()).before(here()))
      .filter(m => m.value.kind == "Definition")
    let entries = defs
      .map(m => (m: m, title: _split-name(m.value.name).title))
      .map(e => e + (key: lower(_plain(e.title)).replace(regex("^[^\p{L}\d]+"), "")))
      .sorted(key: e => e.key)
    set par(justify: false)
    columns(2, gutter: 2.4em, grid(
      columns: (1fr, 1.6em), row-gutter: 0.55em,
      ..entries.map(e => {
        let loc = e.m.location()
        (link(loc)[#e.title #_leader(fill: luma(62%))], link(loc, align(right, _page(loc))))
      }).flatten(),
    ))
  }
}

// ───────────────────────── Notation index ─────────────────────────

#let notation-index() = {
  [#heading(level: 1, outlined: false, bookmarked: true)[Notation] <notation>]
  context {
    let groups = ()
    for ch in _collect(<note-notation>) {
      for s in ch.sections {
        if s.items.len() > 0 { groups.push(s) }
      }
    }
    set par(justify: false)
    for g in groups {
      if g.head != none {
        let p = _num-title(g.head.body)
        block(above: 1.3em, below: 0.6em, sticky: true, link(g.head.location(), {
          set text(font: sans, weight: "bold", size: 9pt, tracking: 0.03em)
          if p.num != none { box(width: 3.1em, p.num) }
          upper(p.title)
        }))
      }
      let cells = ()
      for n in g.items {
        let loc = n.location()
        let owners = query(selector(<note-env>).before(loc))
        let target = if owners.len() > 0 { owners.last().location() } else { loc }
        let meaning = if n.value.meaning != none { n.value.meaning }
          else if owners.len() > 0 { _split-name(owners.last().value.name).title }
          else { [] }
        cells += (
          n.value.symbol,
          link(target)[#meaning #_leader(fill: luma(62%))],
          link(target, align(right, _page(target))),
        )
      }
      pad(left: 2.7em, grid(
        columns: (8.5em, 1fr, 2em), row-gutter: 0.55em, align: horizon, ..cells,
      ))
    }
  }
}

// ───────────────────────── Running head and foot ─────────────────────────

#let _on-page(h, p) = h.location().page() == p

// "Sec. 1.3 Subspaces" on the left; Contents · Notation and the page number on the right.
// Nothing on chapter-opening pages (their number goes in the footer instead).
#let nav-header = context {
  let p = here().page()
  if query(heading.where(level: 1)).filter(h => _on-page(h, p)).len() > 0 { return }
  // A heading counts for this page if it comes before the page, or sits near its top.
  let current(level) = {
    let hs = query(heading.where(level: level, outlined: true)).filter(h => {
      let pos = h.location().position()
      pos.page < p or (pos.page == p and pos.y < 2in)
    })
    if hs.len() > 0 { hs.last() } else { none }
  }
  let sec = current(2)
  let ch = current(1)
  let left = if sec != none {
    let q = _num-title(sec.body)
    if q.num != none [Sec. #q.num #h(0.3em) #q.title] else { q.title }
  } else if ch != none {
    let q = _num-title(ch.body)
    [Chap. #q.num #h(0.3em) #q.title]
  }
  set text(size: 9.5pt)
  grid(
    columns: (1fr, auto),
    emph(left),
    smallcaps[#link(<contents>)[Contents] #h(0.3em)·#h(0.3em) #link(<notation>)[Notation]]
      + h(1.4em) + strong(counter(page).display()),
  )
}

#let nav-footer = context {
  let p = here().page()
  if query(heading.where(level: 1)).filter(h => _on-page(h, p)).len() > 0 {
    align(center, text(size: 9.5pt, counter(page).display()))
  }
}
