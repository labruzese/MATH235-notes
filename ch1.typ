#import "notes.typ": *
#import "functions.typ": *

= 1 Vector Spaces

Throughout, $F$ denotes a field (in practice $RR$ or $CC$).

== 1.2 Vector Spaces

#def[Vector Space][
  A _vector space_ #notation($V$, meaning: [Vector space $V$ over $F$]) over $F$ is a set with two operations,
  addition $V times V -> V$, $(x, y) |-> x + y$, and scalar multiplication $F times V -> V$, $(a, x) |-> a x$,
  such that $forall x, y, z in V$ and $forall a, b in F$:
  / (VS 1): $x + y = y + x$
  / (VS 2): $(x + y) + z = x + (y + z)$
  / (VS 3): $exists 0 in V$ s.t. $x + 0 = x$ $forall x in V$
  / (VS 4): $forall x in V$, $exists y in V$ s.t. $x + y = 0$
  / (VS 5): $1 x = x$
  / (VS 6): $(a b) x = a (b x)$
  / (VS 7): $a (x + y) = a x + a y$
  / (VS 8): $(a + b) x = a x + b x$
  Elements of $F$ are _scalars_; elements of $V$ are _vectors_.
]

#def[$n$-tuples, $F^n$][
  #notation($F^n$, meaning: [$n$-tuples over $F$]) $= {(a_1, dots, a_n) : a_i in F}$, with entrywise addition and scalar multiplication.
  $(a_1, dots, a_n) = (b_1, dots, b_n) <=> a_i = b_i space forall i$. Elements may be written as row or column vectors.
]

#def[Matrices, $M_(m times n) (F)$][
  An $m times n$ matrix over $F$ is a rectangular array with $m$ rows and $n$ columns; $A_(i j)$ is the entry in row $i$,
  column $j$. #notation($M_(m times n) (F)$, meaning: [$m times n$ matrices over $F$]) $=$ set of all $m times n$ matrices over $F$, with
  $(A + B)_(i j) = A_(i j) + B_(i j)$ and $(c A)_(i j) = c A_(i j)$.
  The _zero matrix_ #notation($O$, meaning: [Zero matrix]) has all entries $0$. $A$ is _square_ if $m = n$; its _diagonal entries_ are $A_(i i)$.
  $A = B <=> A_(i j) = B_(i j) space forall i, j$.
]

#def[Function space $cal(F)(S, F)$][
  For a nonempty set $S$: #notation($cal(F)(S, F)$, meaning: [Functions $S -> F$]) $=$ set of all functions $f: S -> F$, with
  $(f + g)(s) = f(s) + g(s)$, $(c f)(s) = c f(s)$. $f = g <=> f(s) = g(s) space forall s in S$.
]

#def[Polynomials, degree, $P(F)$][
  A polynomial with coefficients in $F$ is $f(x) = a_n x^n + dots.c + a_1 x + a_0$, $a_i in F$.
  The _zero polynomial_ has all $a_i = 0$. If $f != 0$, $deg f =$ largest $k$ with $a_k != 0$; by convention
  $deg 0 = -1$. Two polynomials are equal iff all coefficients agree.
  #notation($P(F)$, meaning: [Polynomials over $F$]) $=$ set of all polynomials over $F$, with coefficient-wise addition and scalar multiplication.
]

#def[Sequences][
  A sequence in $F$ is a function $sigma: ZZ_(>0) -> F$, written $(a_n)$ with $a_n = sigma(n)$.
  The set of sequences is a vector space under termwise operations.
]

#thm[1.1 — Cancellation Law for Vector Addition][
  $x, y, z in V$ and $x + z = y + z => x = y$.
]
#proof[
  By (VS 4) pick $v$ with $z + v = 0$. Then
  $x = x + (z + v) = (x + z) + v = (y + z) + v = y + (z + v) = y$.
]

#cor[1.1 Cor. 1 — Uniqueness of $0$][
  The vector $0$ in (VS 3) is unique (the _zero vector_).
]
#proof[
  If $0, 0'$ both satisfy (VS 3): $0 + x = x = 0' + x$ (using VS 1), so $0 = 0'$ by cancellation.
]

#cor[1.1 Cor. 2 — Uniqueness of additive inverses][
  For each $x in V$, the vector $y$ in (VS 4) is unique; it is the _additive inverse_ #notation($-x$, meaning: [Additive inverse of $x$]).
  Write $y - x := y + (-x)$.
]
#proof[
  $x + y = 0 = x + y' => y + x = y' + x => y = y'$.
]

#thm[1.2 — Arithmetic with $0$ and negatives][
  $forall x in V, forall a in F$:
  + $0 x = 0$
  + $(-a) x = -(a x) = a (-x)$
  + $a 0 = 0$
]
#proof[
  (a) $0x + 0x = (0 + 0)x = 0x = 0x + 0$, cancel $0x$.
  (b) $a x + (-a) x = (a - a) x = 0 x = 0$, so $(-a)x = -(a x)$ by uniqueness of inverses. In particular
  $(-1)x = -x$, hence $a(-x) = a((-1)x) = (-a)x$.
  (c) $a 0 = a(0 + 0) = a 0 + a 0$, cancel.
]

== 1.3 Subspaces

#def[Subspace][
  $W subset.eq V$ is a _subspace_ of $V$ if $W$ is a vector space over $F$ under the operations of $V$ (restricted to $W$).
  $V$ and the _zero subspace_ ${0}$ are always subspaces.
]

#thm[1.3 — Subspace test][
  Let $W subset.eq V$. Then $W$ is a subspace of $V$ $<=>$
  + $0 in W$
  + $x + y in W$ $forall x, y in W$
  + $c x in W$ $forall c in F, x in W$
]
#proof[
  ($=>$) Closure is part of being a vector space. $W$ has a zero $0_W$ with $x + 0_W = x$ for $x in W$;
  also $x + 0 = x$ in $V$, so $0_W = 0$ by cancellation, hence $0 in W$.
  ($<==$) (VS 1, 2, 5–8) hold in $W$ because they hold in $V$. (VS 3): $0 in W$.
  (VS 4): $x in W => -x = (-1) x in W$ by (c) and Thm 1.2.
]

#def[Transpose, symmetric matrix][
  For $A in M_(m times n) (F)$, the _transpose_ #notation($A^t$, meaning: [Transpose of $A$]) $in M_(n times m) (F)$ has $(A^t)_(i j) = A_(j i)$.
  $A$ is _symmetric_ if $A^t = A$ (so $A$ is square).
]

#prop[§1.3 — Transpose facts][
  $(a A + b B)^t = a A^t + b B^t$ and $(A^t)^t = A$. Hence the symmetric $n times n$ matrices form a subspace of $M_(n times n) (F)$.
]

#def[Diagonal matrix, upper triangular matrix][
  $M in M_(n times n) (F)$ is _diagonal_ if $M_(i j) = 0$ $forall i != j$. $A in M_(m times n) (F)$ is _upper triangular_ if
  $A_(i j) = 0$ $forall i > j$. Both form subspaces.
]

#def[Trace][
  For $M in M_(n times n) (F)$: #notation($tr(M)$, meaning: [Trace (sum of diagonal entries)]) $= sum_(i=1)^n M_(i i)$.
  Facts: $tr(a A + b B) = a tr(A) + b tr(B)$, $tr(A^t) = tr(A)$, and (§2.3) $tr(A B) = tr(B A)$.
]

#prop[§1.3 — $P_n (F)$ is a subspace][
  #notation($P_n (F)$, meaning: [Polynomials of degree $<= n$]) $= {f in P(F) : deg f <= n}$ is a subspace of $P(F)$ (it contains $0$ since $deg 0 = -1$).
]

#thm[1.4 — Intersections of subspaces][
  Any intersection of subspaces of $V$ is a subspace of $V$.
]
#proof[
  Let $W = inter.big_(i in I) W_i$. $0 in W_i space forall i => 0 in W$. If $x, y in W$ and $c in F$ then $x, y in W_i$ for all $i$,
  so $x + y, c x in W_i$ for all $i$, i.e. $x + y, c x in W$. Apply Thm 1.3.
]

#prop[§1.3 — Unions][
  A union of subspaces need not be a subspace. For subspaces $W_1, W_2$: $W_1 union W_2$ is a subspace $<=>$
  $W_1 subset.eq W_2$ or $W_2 subset.eq W_1$.
]

#def[Sum of subsets (§1.3 exercises)][
  For nonempty $S_1, S_2 subset.eq V$: #notation($S_1 + S_2$, meaning: [Sum of two subsets]) $= {x + y : x in S_1, y in S_2}$.
  If $W_1, W_2$ are subspaces, $W_1 + W_2$ is the smallest subspace of $V$ containing both $W_1$ and $W_2$.
]

#def[Direct sum of two subspaces (§1.3 exercises)][
  $V$ is the _direct sum_ of subspaces $W_1, W_2$, written $V =$ #notation($W_1 plus.o W_2$, meaning: [Direct sum of two subspaces]), if
  $W_1 inter W_2 = {0}$ and $W_1 + W_2 = V$.
  Equivalently: each $v in V$ can be written _uniquely_ as $v = w_1 + w_2$ with $w_1 in W_1$, $w_2 in W_2$.
  (General version: §5.2.)
]

== 1.4 Linear Combinations and Systems of Linear Equations

#def[Linear combination][
  Let $S subset.eq V$, $S != emptyset$. $v in V$ is a _linear combination_ of vectors of $S$ if
  $exists$ finitely many $u_1, dots, u_n in S$ and $a_1, dots, a_n in F$ with $v = a_1 u_1 + dots.c + a_n u_n$.
  The $a_i$ are the _coefficients_. Note: $0 = 0 u$ is a linear combination of any nonempty $S$.
]

#prop[§1.4 — Solving systems][
  The following operations on a system of linear equations do not change its solution set:
  (1) interchanging two equations; (2) multiplying an equation by a nonzero scalar;
  (3) adding a multiple of one equation to another. (Proved in §3.4.)
]

#def[Span][
  For $S subset.eq V$, $S != emptyset$: #notation($span(S)$, meaning: [Span of $S$]) $=$ the set of all linear combinations of vectors of $S$.
  Convention: $span(emptyset) = {0}$.
]

#thm[1.5 — Span is the smallest subspace containing $S$][
  For any $S subset.eq V$: $span(S)$ is a subspace of $V$, and every subspace $W$ with $S subset.eq W$ satisfies
  $span(S) subset.eq W$.
]
#proof[
  If $S = emptyset$, $span(S) = {0}$, done. Else pick $z in S$: $0 = 0 z in span(S)$. If
  $x = sum a_i u_i$, $y = sum b_j w_j$ ($u_i, w_j in S$), then $x + y$ and $c x = sum (c a_i) u_i$ are again linear
  combinations of vectors of $S$. So $span(S)$ is a subspace (Thm 1.3).
  If $W supset.eq S$ is a subspace, closure of $W$ under $+$ and scalar multiplication gives every linear combination
  of elements of $S$ in $W$.
]

#def[Generating set][
  $S subset.eq V$ _generates_ (_spans_) $V$ if $span(S) = V$.
]

== 1.5 Linear Dependence and Linear Independence

#def[Linearly dependent][
  $S subset.eq V$ is _linearly dependent_ if $exists$ finitely many _distinct_ $u_1, dots, u_n in S$ and scalars
  $a_1, dots, a_n$, _not all zero_, with $a_1 u_1 + dots.c + a_n u_n = 0$ (a _nontrivial representation_ of $0$).
]

#def[Linearly independent][
  $S subset.eq V$ is _linearly independent_ if it is not linearly dependent; i.e. for distinct $u_1, dots, u_n in S$,
  $sum a_i u_i = 0 => a_1 = dots.c = a_n = 0$.
]

#prop[§1.5 — Basic facts on independence][
  + $emptyset$ is linearly independent.
  + ${u}$ is linearly independent $<=> u != 0$.
  + Any set containing $0$ is linearly dependent.
  + $S$ is linearly dependent $<=>$ $exists u in S$ with $u in span(S without {u})$
    (some vector of $S$ is a linear combination of the others).
]
#proof[
  (a),(b),(c) are immediate from the definition (for (b): $a u = 0$, $a != 0 => u = a^(-1)(a u) = 0$).
  (d) If $sum a_i u_i = 0$ with $a_k != 0$, then $u_k = -a_k^(-1) sum_(i != k) a_i u_i$.
  Conversely $u_k = sum_(i != k) b_i u_i$ gives the nontrivial representation $sum_(i != k) b_i u_i - u_k = 0$.
]

#thm[1.6 — Supersets of dependent sets][
  $S_1 subset.eq S_2 subset.eq V$ and $S_1$ linearly dependent $=> S_2$ linearly dependent.
]
#proof[
  A nontrivial representation of $0$ using vectors of $S_1$ is one using vectors of $S_2$.
]

#cor[1.6 Cor. — Subsets of independent sets][
  $S_1 subset.eq S_2 subset.eq V$ and $S_2$ linearly independent $=> S_1$ linearly independent.
]
#proof[Contrapositive of Thm 1.6.]

#thm[1.7 — Adding a vector to an independent set][
  Let $S$ be linearly independent and $v in V without S$. Then $S union {v}$ is linearly dependent $<=> v in span(S)$.
]
#proof[
  ($=>$) Take distinct $u_1, dots, u_n in S union {v}$ and $a_i$ not all $0$ with $sum a_i u_i = 0$.
  Since $S$ is independent, $v$ must be among them, say $u_1 = v$, with $a_1 != 0$. Then
  $v = -a_1^(-1)(a_2 u_2 + dots.c + a_n u_n) in span(S)$.
  ($<==$) If $v = sum b_i u_i$ with $u_i in S$, then $sum b_i u_i + (-1) v = 0$ is nontrivial (coefficient of $v$ is
  $-1$, and $v != u_i$ since $v in.not S$).
]

== 1.6 Bases and Dimension

#def[Basis][
  A _basis_ $beta$ for $V$ is a linearly independent subset of $V$ that generates $V$.
  E.g. $emptyset$ is a basis for ${0}$.
]

#def[Standard bases][
  $F^n$: ${e_1, dots, e_n}$, $e_j = (0, dots, 0, 1, 0, dots, 0)$ (1 in position $j$).
  $P_n (F)$: ${1, x, x^2, dots, x^n}$. $P(F)$: ${1, x, x^2, dots}$.
  $M_(m times n) (F)$: ${E^(i j)}$, where $E^(i j)$ has a $1$ in position $(i, j)$ and $0$ elsewhere.
]

#thm[1.8 — Unique representation][
  Let $beta = {u_1, dots, u_n} subset.eq V$. $beta$ is a basis for $V$ $<=>$ $forall v in V$, $exists!$ $a_1, dots, a_n in F$ with
  $v = a_1 u_1 + dots.c + a_n u_n$.
]
#proof[
  ($=>$) Existence: $beta$ spans. Uniqueness: $sum a_i u_i = sum b_i u_i => sum (a_i - b_i) u_i = 0 => a_i = b_i$ by independence.
  ($<==$) Existence $=>$ $beta$ spans. Uniqueness applied to $v = 0$ (which has the trivial representation)
  $=> beta$ independent.
]

#prop[§1.6 — Coordinates][
  By Thm 1.8, a basis ${u_1, dots, u_n}$ of $V$ gives a bijection $V <-> F^n$, $v = sum a_i u_i |-> (a_1, dots, a_n)$.
  (Made precise in §2.2 / Thm 2.21.)
]

#thm[1.9 — Finite spanning sets contain a basis][
  If $V$ is generated by a finite set $S$, then some subset of $S$ is a basis for $V$. Hence $V$ has a finite basis.
]
#proof[
  If $S = emptyset$ or $S = {0}$, then $V = {0}$ and $emptyset subset.eq S$ is a basis. Otherwise choose a maximal linearly
  independent subset $beta subset.eq S$ (start with some $u_1 != 0$ and keep adjoining elements of $S$ while independence is
  preserved; this stops since $S$ is finite). For $v in S without beta$, $beta union {v}$ is dependent, so $v in span(beta)$
  (Thm 1.7). Thus $S subset.eq span(beta)$, so $V = span(S) subset.eq span(beta)$ (Thm 1.5). So $beta$ is a basis.
]

#thm[1.10 — Replacement Theorem][
  Let $V$ be generated by a set $G$ with $|G| = n$, and let $L subset.eq V$ be linearly independent with $|L| = m$.
  Then $m <= n$, and $exists H subset.eq G$ with $|H| = n - m$ such that $L union H$ generates $V$.
]
#proof[
  Induction on $m$. $m = 0$: $L = emptyset$, take $H = G$.
  Step: let $L = {v_1, dots, v_(m+1)}$ be independent. ${v_1, dots, v_m}$ is independent, so by hypothesis $m <= n$ and
  some ${u_1, dots, u_(n-m)} subset.eq G$ has ${v_1, dots, v_m, u_1, dots, u_(n-m)}$ spanning $V$. Write
  $v_(m+1) = sum_(i=1)^m a_i v_i + sum_(j=1)^(n-m) b_j u_j$.
  If all $b_j = 0$ (in particular if $n = m$), then $v_(m+1) in span{v_1, dots, v_m}$, contradicting independence of $L$
  (Thm 1.7). So $n > m$, i.e. $m + 1 <= n$, and WLOG $b_1 != 0$. Solving,
  $u_1 = b_1^(-1)(v_(m+1) - sum a_i v_i - sum_(j >= 2) b_j u_j) in span(L union H)$ with $H = {u_2, dots, u_(n-m)}$,
  $|H| = n - (m+1)$. So $span(L union H)$ contains $v_1, dots, v_m, u_1, dots, u_(n-m)$, hence equals $V$ (Thm 1.5).
]

#cor[1.10 Cor. 1 — All bases have the same size][
  If $V$ has a finite basis, then every basis of $V$ is finite and has the same number of vectors.
]
#proof[
  Let $beta$ be a basis with $|beta| = n$, $gamma$ any basis. If $gamma$ had $n + 1$ distinct vectors, those form an
  independent set (Cor. to 1.6), and Replacement (with $G = beta$) gives $n + 1 <= n$. So $gamma$ is finite, $|gamma| = m <= n$.
  Swapping roles, $n <= m$.
]

#def[Finite-dimensional, dimension][
  $V$ is _finite-dimensional_ if it has a finite basis; then #notation($dim(V)$, meaning: [Dimension of $V$]) $=$ the (unique) number of vectors in
  any basis. Otherwise $V$ is _infinite-dimensional_.
  E.g. $dim {0} = 0$, $dim F^n = n$, $dim M_(m times n) (F) = m n$, $dim P_n (F) = n + 1$; $dim_CC CC = 1$, $dim_RR CC = 2$;
  $P(F)$ is infinite-dimensional.
]

#cor[1.10 Cor. 2 — Counting with $dim(V) = n$][
  Let $dim(V) = n$.
  + Any finite generating set for $V$ has $>= n$ vectors, and a generating set with exactly $n$ vectors is a basis.
  + Any linearly independent subset of $V$ with exactly $n$ vectors is a basis.
  + Every linearly independent subset of $V$ can be extended to a basis: $L$ independent $=> exists$ basis $beta supset.eq L$.
]
#proof[
  Fix a basis $beta$, $|beta| = n$.
  (a) A finite generating set $G$ contains a basis $H$ (Thm 1.9), and $|H| = n$ (Cor. 1), so $|G| >= n$; if $|G| = n$ then $H = G$.
  (b) Replacement with $G = beta$, $|L| = n$: $exists H subset.eq beta$, $|H| = 0$, with $L union H = L$ spanning. So $L$ is a basis.
  (c) $|L| = m$. Replacement gives $H subset.eq beta$, $|H| = n - m$, with $L union H$ spanning; $|L union H| <= n$, so by
  (a) $|L union H| = n$ and $L union H$ is a basis.
]

#thm[1.11 — Dimension of subspaces][
  $W$ a subspace of finite-dimensional $V$ $=>$ $W$ is finite-dimensional and $dim(W) <= dim(V)$.
  If moreover $dim(W) = dim(V)$, then $W = V$.
]
#proof[
  Let $n = dim V$. If $W = {0}$, done. Otherwise build $x_1, x_2, dots in W$ keeping ${x_1, dots, x_k}$ independent.
  By Replacement, no independent subset of $V$ has $> n$ vectors, so this stops at some $k <= n$ with ${x_1, dots, x_k}$
  independent and ${x_1, dots, x_k, w}$ dependent for all $w in W$; by Thm 1.7 it spans $W$, so it is a basis, and
  $dim W = k <= n$. If $k = n$, a basis of $W$ is an independent set of $n$ vectors in $V$, hence a basis of $V$
  (Cor. 2(b)), so $W = V$.
]

#cor[1.11 Cor. — Extending a basis of a subspace][
  If $W$ is a subspace of finite-dimensional $V$, any basis for $W$ can be extended to a basis for $V$.
]
#proof[A basis of $W$ is an independent subset of $V$; apply Cor. 2(c) to Thm 1.10.]

#def[Lagrange polynomials][
  Let $c_0, c_1, dots, c_n in F$ be distinct. The _Lagrange polynomials_ associated with $c_0, dots, c_n$ are
  $ f_i (x) = product_(k = 0, k != i)^n (x - c_k)/(c_i - c_k), quad i = 0, dots, n. $
  Each $f_i in P_n (F)$ has degree $n$ and $f_i (c_j) = delta_(i j)$ ($= 1$ if $i = j$, $0$ otherwise).
]

#prop[§1.6 — Lagrange interpolation formula][
  $beta = {f_0, dots, f_n}$ is a basis for $P_n (F)$, and every $g in P_n (F)$ satisfies
  $ g = sum_(i=0)^n g(c_i) f_i. $
  Consequences: given distinct $c_0, dots, c_n$ and any $b_0, dots, b_n in F$, $exists!$ $g in P_n (F)$ with $g(c_i) = b_i$
  $forall i$, namely $g = sum b_i f_i$. A polynomial in $P_n (F)$ with $n + 1$ distinct zeros is the zero polynomial.
]
#proof[
  If $sum a_i f_i = 0$, evaluating at $c_j$ gives $a_j = 0$; so $beta$ is independent with $n + 1 = dim P_n (F)$ vectors,
  hence a basis (Cor. 2(b) to 1.10). Write $g = sum b_i f_i$; evaluating at $c_j$ gives $b_j = g(c_j)$.
  Uniqueness of the interpolant: two such polynomials have the same coordinates $g(c_i) = b_i$ in $beta$.
  If $g in P_n (F)$ vanishes at $c_0, dots, c_n$, then $g = sum 0 dot f_i = 0$.
]

#definitions-index()
