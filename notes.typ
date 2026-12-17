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

#let _leader = box(width: 1fr, repeat[#h(0.3em).#h(0.3em)])
#let _page(loc) = counter(page).at(loc).first()

#let note-outline(title: [Contents], kinds: none) = context {
  heading(level: 1, outlined: false, title)
  for m in query(<note-env>) {
    let v = m.value
    if kinds != none and v.kind not in kinds { continue }
    let loc = m.location()
    link(loc)[#v.kind (#v.name) #_leader #_page(loc)]
    linebreak()
  }
}

#let notation-index(title: [Notation]) = context {
  heading(level: 1, outlined: false, title)
  let rows = ()
  for n in query(<note-notation>) {
    let loc = n.location()
    let owners = query(selector(<note-env>).before(loc))
    let target = if owners.len() > 0 { owners.last().location() } else { loc }
    let text = if n.value.meaning != none { n.value.meaning }
      else if owners.len() > 0 { owners.last().value.name }
      else { [] }
    rows += (n.value.symbol, link(target, text), link(target, str(_page(target))))
  }
  table(
    columns: (auto, 1fr, auto),
    stroke: none,
    inset: (x: 0.6em, y: 0.4em),
    table.header([*Symbol*], [*Introduced in*], [*Page*]),
    table.hline(stroke: 0.5pt),
    ..rows,
  )
}