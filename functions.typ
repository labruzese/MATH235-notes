#let span = math.op("span")
#let rank = math.op("rank")
#let tr = math.op("tr")
#set math.mat(delim: "[")
#let inv(T) = $#T^(-1)$
#let diag(l) = l.enumerate().map(((i, v)) =>
  range(l.len()).map(j => if i == j { v } else { 0 })
)
#let ip(a, b) = $lr(⟨#a, #b⟩)$
#let conj(z) = $overline(#z)$
#let adj(T) = $#T^*$