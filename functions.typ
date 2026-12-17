#let span = math.op("span")
#let rank = math.op("rank")
#let nullity = math.op("nullity")
#let tr = math.op("tr")
#let inv(T) = $#T^(-1)$
#let diag(l) = l.enumerate().map(((i, v)) =>
  range(l.len()).map(j => if i == j { v } else { 0 })
)
#let ip(a, b) = $lr(⟨#a, #b⟩)$
#let conj(z) = $overline(#z)$
#let adj(T) = $#T^*$
// 𝓛(V, W): the space of linear maps V -> W
#let Lin = $cal(L)$
// Note: `set` rules do not carry across `#import`, so `#set math.mat(delim: "[")`
// lives in main.typ.
