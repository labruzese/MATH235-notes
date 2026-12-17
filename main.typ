#import "notes.typ": *
#import "functions.typ": *

#set page(paper: "us-letter", margin: 1in, numbering: "1")
#set text(size: 11pt)
 
#note-outline()
#notation-index()
#pagebreak()

= Inner Product Spaces

== Inner Products and Norms
#def[Inner Product][
  Let $V$ be a vector space over $F$. An inner product on $V$ is a function that assigns, to every ordered pair of vectors $x, y in V$, a scalar, denoted #notation($ip(x, y)$) $in F$, such that $forall x, y, z in V$ and $forall c in F$, the following hold:
  + $ip(a x + b z, y) = a ip(x, y) + b ip(z, y)$
  + $conj(ip(x, y)) = ip(x, y)$, where #notation($conj(x)$, meaning: "Complex conjugation") denotes complex conjugation
  + $x != 0 => ip(x, x) in RR_+$ 
]

#def[Conjugate Transpose, Adjoint of $A$][
  Let $A in M_(m times n)(F)$. We define the conjugate transpose or adjoint of $A$ to be the $n times n$ matrix #notation($adj(A)$) such that $(adj(A))_(i j) = conj(A)_(j i)$ for all $i, j$.
]

