// ───────────────────────── Note environments ─────────────────────────

#let note-env(kind) = (name, body) => {
  block(width: 100%, above: 1.2em, below: 1.2em, breakable: true)[
    #metadata((kind: kind, name: name)) <note-env>
    #h(1.5em)*#kind* (#name). #body
  ]
}

#let def = note-env("Definition")
#let thm = note-env("Theorem")
#let lemma      = note-env("Lemma")
#let prop = note-env("Proposition")
#let cor = note-env("Corollary")

#let proof(body) = block(width: 100%, below: 1.2em)[
  #h(1.5em)_Proof._ #body #h(1fr) $square$
]

#let notation(symbol, meaning: none) = {
  [#metadata((symbol: symbol, meaning: meaning)) <note-notation>]
  symbol
}

// ───────────────────────── Navigation styling ─────────────────────────

#let _ink = luma(22%)
#let _muted = luma(52%)
#let _stripe = luma(96.5%)
#let _rule = luma(84%)
#let _accent = rgb("#3d5a78")
#let _band = rgb("#eef2f6")

// Soft colour per kind of result: (short label, background, text).
#let _kinds = (
  "Definition": (short: "Def", plural: "definitions", fill: rgb("#e7eef8"), ink: rgb("#30548a")),
  "Theorem": (short: "Thm", plural: "theorems", fill: rgb("#e5f2e9"), ink: rgb("#2c6844")),
  "Corollary": (short: "Cor", plural: "corollaries", fill: rgb("#f6efe0"), ink: rgb("#7d5d26")),
  "Lemma": (short: "Lem", plural: "lemmas", fill: rgb("#f0e9f6"), ink: rgb("#634683")),
  "Proposition": (short: "Prop", plural: "propositions", fill: rgb("#edf0f3"), ink: rgb("#4a5361")),
)

#let _page(loc) = counter(page).at(loc).first()
#let _leader = box(width: 1fr, repeat[#h(0.45em)#text(fill: luma(78%))[.]#h(0.45em)])

#let _tag(kind, label) = {
  let k = _kinds.at(kind, default: (fill: luma(94%), ink: _muted))
  box(
    fill: k.fill, radius: 2.5pt, width: 3.6em, inset: (y: 0.22em),
    align(center, text(size: 0.8em, weight: "semibold", fill: k.ink, label)),
  )
}

// Split a name like [2.3 — Dimension Theorem] into its number and its title.
#let _space = [ ].func()
#let _seq = [a *b*].func()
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

// Turn (kind, name) into a tag ("Cor 2"), a number column ("1.10") and a title.
#let _classify(kind, name) = {
  let parts = _split-name(name)
  let short = _kinds.at(kind, default: (short: kind)).short
  let tag = short
  let number = ""
  if parts.num != none {
    // Section prefixes like "§4.2" are redundant under the section heading.
    let n = parts.num.replace(regex("^§\s*\d+\.\d+\s*"), "")
    if kind == "Corollary" and n.contains("Cor.") {
      let bits = n.split("Cor.")
      number = bits.at(0).trim()
      let k = bits.at(1).trim()
      if k != "" { tag = short + " " + k }
    } else if kind == "Lemma" {
      let k = n.replace("Lemma", "").trim()
      if k != "" { tag = short + " " + k }
    } else {
      number = n
    }
    if number.starts-with("Lemma") { number = "Lem " + number.replace("Lemma", "").trim() }
  }
  (tag: tag, number: number, title: parts.title)
}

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

#let _chapter-band(head) = {
  let loc = head.location()
  block(
    width: 100%, fill: _band, radius: 3pt, inset: (x: 0.7em, y: 0.5em),
    above: 1.4em, below: 0.7em, sticky: true,
    link(loc, text(size: 1.12em, weight: "bold", fill: _accent, head.body)
      + h(1fr) + text(fill: _muted, str(_page(loc)))),
  )
}

#let _section-line(head) = {
  let loc = head.location()
  block(
    width: 100%, stroke: (bottom: 0.5pt + _rule), inset: (x: 0.2em, bottom: 0.25em),
    above: 0.9em, below: 0.3em, sticky: true,
    link(loc, text(weight: "semibold", fill: _accent, head.body)
      + h(1fr) + text(fill: _muted, str(_page(loc)))),
  )
}

#let _legend = {
  set text(size: 0.9em)
  for (kind, k) in _kinds.pairs() {
    box(_tag(kind, k.short)) + h(0.35em) + text(fill: _muted, k.plural) + h(1em)
  }
}

// ───────────────────────── Contents ─────────────────────────

#let note-outline(title: [Contents], kinds: none) = context {
  [#heading(level: 1, outlined: false, bookmarked: true, title) <contents>]
  let chapters = _collect(<note-env>)
  set text(fill: _ink)

  // 1. At a glance: chapters and sections only.
  block(below: 0.6em, text(weight: "bold", fill: _accent, size: 1.05em)[At a glance])
  {
    set par(leading: 0.55em)
    for ch in chapters {
      if ch.head != none {
        let loc = ch.head.location()
        block(above: 0.8em, below: 0.35em, link(loc,
          text(weight: "bold", ch.head.body) + _leader + text(weight: "bold", str(_page(loc)))))
      }
      for s in ch.sections {
        if s.head == none { continue }
        let loc = s.head.location()
        block(above: 0.3em, below: 0.3em, inset: (left: 1.2em), link(loc,
          s.head.body + _leader + text(fill: _muted, str(_page(loc)))))
      }
    }
    block(above: 0.9em, link(<notation>,
      text(weight: "bold")[Notation index] + _leader + text(weight: "bold", context str(_page(locate(<notation>))))))
  }

  // 2. Every result, grouped by section.
  pagebreak(weak: true)
  block(below: 0.5em, text(weight: "bold", fill: _accent, size: 1.05em)[All results by section])
  block(below: 0.8em, _legend)

  set text(size: 0.92em)
  for ch in chapters {
    if ch.head != none { _chapter-band(ch.head) }
    for s in ch.sections {
      let items = s.items.filter(m => kinds == none or m.value.kind in kinds)
      if items.len() == 0 { continue }
      if s.head != none { _section-line(s.head) }
      let cells = ()
      for m in items {
        let loc = m.location()
        let c = _classify(m.value.kind, m.value.name)
        cells += (
          _tag(m.value.kind, c.tag),
          text(fill: _muted, number-width: "tabular", c.number),
          link(loc, c.title),
          link(loc, text(fill: _muted, str(_page(loc)))),
        )
      }
      grid(
        columns: (3.9em, 3.3em, 1fr, 2em),
        align: (left + horizon, left + horizon, left + horizon, right + horizon),
        inset: (x: 0.35em, y: 0.3em),
        fill: (_, y) => if calc.odd(y) { _stripe },
        ..cells,
      )
    }
  }
}

// ───────────────────────── Notation index ─────────────────────────

#let notation-index(title: [Notation]) = context {
  pagebreak(weak: true)
  [#heading(level: 1, outlined: false, bookmarked: true, title) <notation>]
  set text(fill: _ink)
  block(below: 0.9em, text(fill: _muted, size: 0.92em)[
    Grouped by the section where each symbol is introduced. Click a meaning or page number to jump there.
  ])

  let groups = ()
  for ch in _collect(<note-notation>) {
    for s in ch.sections {
      if s.items.len() > 0 { groups.push(s) }
    }
  }

  set text(size: 0.92em)
  columns(2, gutter: 1.8em, for g in groups {
    if g.head != none {
      let loc = g.head.location()
      block(
        width: 100%, stroke: (bottom: 0.5pt + _rule), inset: (x: 0.2em, bottom: 0.25em),
        above: 1em, below: 0.3em, sticky: true,
        link(loc, text(weight: "semibold", fill: _accent, g.head.body)),
      )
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
        link(target, meaning),
        link(target, text(fill: _muted, str(_page(target)))),
      )
    }
    grid(
      columns: (7em, 1fr, 1.8em),
      align: (left + horizon, left + horizon, right + horizon),
      inset: (x: 0.3em, y: 0.38em),
      fill: (_, y) => if calc.odd(y) { _stripe },
      ..cells,
    )
  })
}

// ───────────────────────── Running header ─────────────────────────

// Current section on the left; links back to Contents / Notation on the right.
// Shown only on pages after the front matter.
#let nav-header = context {
  let chapters = query(heading.where(level: 1, outlined: true))
  if chapters.len() == 0 { return }
  let p = here().page()
  if p < chapters.first().location().page() { return }
  let on-page(h) = h.location().page() == p
  let current(level) = {
    let here-hs = query(heading.where(level: level, outlined: true)).filter(on-page)
    if here-hs.len() > 0 { return here-hs.first() }
    let before = query(heading.where(level: level, outlined: true).before(here()))
    if before.len() > 0 { before.last() } else { none }
  }
  let ch = current(1)
  let sec = current(2)
  set text(size: 0.8em, fill: _muted)
  let left = if ch != none and on-page(ch) { [] }
    else if sec != none { sec.body }
    else if ch != none { ch.body }
  block(width: 100%, stroke: (bottom: 0.4pt + luma(88%)), inset: (bottom: 0.35em),
    left + h(1fr) + link(<contents>)[Contents] + h(0.6em) + [·] + h(0.6em) + link(<notation>)[Notation])
}
