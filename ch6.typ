#import "notes.typ": *
#import "functions.typ": *

= 6 Inner Product Spaces

Throughout, $F = RR$ or $CC$.

== 6.1 Inner Products and Norms

#def[Inner Product][
  Let $V$ be a vector space over $F$. An _inner product_ on $V$ is a function that assigns to every ordered pair
  $x, y in V$ a scalar #notation($ip(x, y)$, meaning: [Inner product]) $in F$ such that $forall x, y, z in V$, $forall c in F$:
  + $ip(x + z, y) = ip(x, y) + ip(z, y)$
  + $ip(c x, y) = c ip(x, y)$
  + $conj(ip(x, y)) = ip(y, x)$, where #notation($conj(c)$, meaning: "Complex conjugation") is complex conjugation
  + $ip(x, x) > 0$ if $x != 0$
  (a), (b) $=>$ linear in the first slot: $ip(sum a_i v_i, y) = sum a_i ip(v_i, y)$. If $F = RR$, (c) says $ip(x, y) = ip(y, x)$.
]

#def[Standard inner product on $F^n$][
  For $x = (a_1, dots, a_n)$, $y = (b_1, dots, b_n) in F^n$: $ip(x, y) = sum_(i=1)^n a_i conj(b_i)$
  (the dot product when $F = RR$). If $ip(dot, dot)$ is an inner product and $r > 0$, then $r ip(dot, dot)$ is one too.
  On $C([0, 1])$ (real continuous functions): $ip(f, g) = integral_0^1 f(t) g(t) dif t$.
]

#def[Conjugate Transpose, Adjoint of $A$][
  For $A in M_(m times n) (F)$, the _conjugate transpose_ or _adjoint_ of $A$ is the $n times m$ matrix #notation($adj(A)$, meaning: [Conjugate transpose (adjoint) of $A$])
  with $(adj(A))_(i j) = conj(A_(j i))$ for all $i, j$. If $F = RR$, $A^* = A^t$.
]

#def[Frobenius inner product][
  On $M_(n times n) (F)$: $ip(A, B) = tr(B^* A)$.
]

#def[Inner product space][
  An _inner product space_ is a vector space $V$ over $F$ with a specified inner product. _Complex_ if $F = CC$, _real_ if
  $F = RR$. Unless stated otherwise, $F^n$ carries the standard inner product.
  Key example #notation($H$, meaning: [Continuous $[0, 2pi] -> CC$, with inner product]): continuous $f: [0, 2pi] -> CC$ with $ip(f, g) = 1/(2pi) integral_0^(2pi) f(t) conj(g(t)) dif t$.
]

#thm[6.1 — Properties of inner products][
  $V$ an inner product space. $forall x, y, z in V$, $c in F$:
  + $ip(x, y + z) = ip(x, y) + ip(x, z)$
  + $ip(x, c y) = conj(c) ip(x, y)$
  + $ip(x, 0) = ip(0, x) = 0$
  + $ip(x, x) = 0 <=> x = 0$
  + If $ip(x, y) = ip(x, z)$ $forall x in V$, then $y = z$.
  ((a), (b): conjugate-linear in the second slot.)
]
#proof[
  (a) $ip(x, y + z) = conj(ip(y + z, x)) = conj(ip(y, x)) + conj(ip(z, x)) = ip(x, y) + ip(x, z)$.
  (b) $ip(x, c y) = conj(ip(c y, x)) = conj(c) conj(ip(y, x)) = conj(c) ip(x, y)$.
  (c) $ip(0, x) = ip(0 dot 0, x) = 0 ip(0, x) = 0$, and $ip(x, 0) = conj(ip(0, x)) = 0$.
  (d) ($<==$) by (c); ($=>$) by axiom (d).
  (e) $ip(x, y - z) = 0$ $forall x$; take $x = y - z$ and use (d).
]

#def[Norm (length)][
  For $x$ in an inner product space: #notation($norm(x)$, meaning: [Norm (length) of $x$]) $= sqrt(ip(x, x))$. In $F^n$: $norm(x) = (sum abs(a_i)^2)^(1/2)$.
]

#thm[6.2 — Properties of the norm][
  $V$ an inner product space over $F$. $forall x, y in V$, $c in F$:
  + $norm(c x) = abs(c) dot norm(x)$
  + $norm(x) = 0 <=> x = 0$; in any case $norm(x) >= 0$
  + (_Cauchy–Schwarz Inequality_) $abs(ip(x, y)) <= norm(x) dot norm(y)$
  + (_Triangle Inequality_) $norm(x + y) <= norm(x) + norm(y)$
]
#proof[
  (a) $norm(c x)^2 = ip(c x, c x) = c conj(c) ip(x, x) = abs(c)^2 norm(x)^2$. (b) Thm 6.1(d).
  (c) Trivial if $y = 0$. Otherwise, for $c in F$,
  $0 <= norm(x - c y)^2 = ip(x, x) - conj(c) ip(x, y) - c ip(y, x) + abs(c)^2 ip(y, y)$.
  Put $c = ip(x, y) / ip(y, y)$: each of the last three terms has absolute value $abs(ip(x, y))^2 / norm(y)^2$, giving
  $0 <= norm(x)^2 - abs(ip(x, y))^2 / norm(y)^2$.
  (d) $norm(x + y)^2 = norm(x)^2 + 2 "Re" ip(x, y) + norm(y)^2 <= norm(x)^2 + 2 abs(ip(x, y)) + norm(y)^2
  <= norm(x)^2 + 2 norm(x) norm(y) + norm(y)^2 = (norm(x) + norm(y))^2$, using (c).
]

#def[Orthogonal, unit vector, orthonormal][
  In an inner product space $V$: $x, y$ are _orthogonal_ (_perpendicular_) if $ip(x, y) = 0$. $S subset.eq V$ is _orthogonal_ if any
  two distinct vectors of $S$ are orthogonal. $x$ is a _unit vector_ if $norm(x) = 1$. $S$ is _orthonormal_ if it is orthogonal
  and consists of unit vectors; i.e. $S = {v_1, v_2, dots}$ with $ip(v_i, v_j) = delta_(i j)$.
  _Normalizing_ $x != 0$: replace it with the unit vector $x / norm(x)$.
  Example: ${e^(i n t) : n in ZZ}$ is orthonormal in $H$.
]

#def[Norm on a vector space (§6.1 exercises)][
  For $V$ over $F$ (with or without an inner product), a _norm_ is a function $norm(dot): V -> RR$ such that
  $forall x, y in V$, $a in F$: (1) $norm(x) >= 0$, with $norm(x) = 0 <=> x = 0$; (2) $norm(a x) = abs(a) norm(x)$;
  (3) $norm(x + y) <= norm(x) + norm(y)$.
]

#prop[§6.1 — Identities (exercises)][
  In an inner product space:
  + (Pythagoras) $ip(x, y) = 0 => norm(x + y)^2 = norm(x)^2 + norm(y)^2$.
  + (Parallelogram law) $norm(x + y)^2 + norm(x - y)^2 = 2 norm(x)^2 + 2 norm(y)^2$.
  + (Polar identities) $F = RR$: $ip(x, y) = 1/4 norm(x + y)^2 - 1/4 norm(x - y)^2$.
    $F = CC$: $ip(x, y) = 1/4 sum_(k=1)^4 i^k norm(x + i^k y)^2$.
]
#proof[Expand $norm(x plus.minus y)^2 = norm(x)^2 plus.minus 2 "Re" ip(x, y) + norm(y)^2$ (and similarly with $i^k y$).]

== 6.2 The Gram–Schmidt Orthogonalization Process and Orthogonal Complements

#def[Orthonormal basis][
  A subset of an inner product space $V$ is an _orthonormal basis_ for $V$ if it is an ordered basis that is orthonormal.
]

#thm[6.3 — Coefficients relative to an orthogonal set][
  $V$ an inner product space, $S = {v_1, dots, v_k}$ an orthogonal subset of _nonzero_ vectors. If $y in span(S)$, then
  $ y = sum_(i=1)^k ip(y, v_i) / norm(v_i)^2 v_i. $
]
#proof[
  $y = sum a_i v_i => ip(y, v_j) = sum_i a_i ip(v_i, v_j) = a_j norm(v_j)^2$, so $a_j = ip(y, v_j) / norm(v_j)^2$.
]

#cor[6.3 Cor. 1 — Orthonormal case][
  If moreover $S$ is orthonormal and $y in span(S)$, then $y = sum_(i=1)^k ip(y, v_i) v_i$.
]

#cor[6.3 Cor. 2 — Orthogonal ⟹ independent][
  $V$ an inner product space, $S$ an orthogonal subset of nonzero vectors $=> S$ is linearly independent.
]
#proof[If $sum a_i v_i = 0$ ($v_i in S$), Thm 6.3 with $y = 0$ gives $a_j = ip(0, v_j) / norm(v_j)^2 = 0$.]

#thm[6.4 — Gram–Schmidt process][
  $V$ an inner product space, $S = {w_1, dots, w_n}$ linearly independent. Define $S' = {v_1, dots, v_n}$ by $v_1 = w_1$ and
  $ v_k = w_k - sum_(j=1)^(k-1) ip(w_k, v_j) / norm(v_j)^2 v_j quad (2 <= k <= n). $
  Then $S'$ is an orthogonal set of nonzero vectors with $span(S') = span(S)$.
]
#proof[
  Induction on $n$, with $S_k = {w_1, dots, w_k}$, $S'_k = {v_1, dots, v_k}$. $k = 1$: $v_1 = w_1 != 0$.
  Assume $S'_(k-1)$ is orthogonal, nonzero, with $span(S'_(k-1)) = span(S_(k-1))$.
  $v_k != 0$: otherwise $w_k in span(S'_(k-1)) = span(S_(k-1))$, contradicting independence of $S_k$.
  Orthogonality: for $i < k$, $ip(v_k, v_i) = ip(w_k, v_i) - ip(w_k, v_i) / norm(v_i)^2 norm(v_i)^2 = 0$.
  Span: $v_k in span(S_k)$, so $span(S'_k) subset.eq span(S_k)$; $S'_k$ is independent (Cor. 2 to 6.3), so both have dimension
  $k$, hence are equal (1.11).
]

#thm[6.5 — Orthonormal bases exist][
  A nonzero finite-dimensional inner product space $V$ has an orthonormal basis $beta$. If $beta = {v_1, dots, v_n}$ and
  $x in V$, then
  $ x = sum_(i=1)^n ip(x, v_i) v_i. $
]
#proof[
  Apply Gram–Schmidt to any ordered basis and normalize: an orthonormal set (independent by Cor. 2 to 6.3) spanning $V$.
  The expansion is Cor. 1 to 6.3.
]

#cor[6.5 Cor. — Entries of $[T]_beta$][
  $V$ finite-dimensional with orthonormal ordered basis $beta = {v_1, dots, v_n}$, $T$ a linear operator, $A = [T]_beta$
  $=>$ $A_(i j) = ip(T(v_j), v_i)$ $forall i, j$.
]
#proof[By Thm 6.5, $T(v_j) = sum_i ip(T(v_j), v_i) v_i$.]

#def[Fourier coefficients][
  $beta$ an orthonormal subset (possibly infinite) of an inner product space $V$, $x in V$. The _Fourier coefficients_ of $x$
  relative to $beta$ are the scalars $ip(x, y)$, $y in beta$.
]

#def[Orthogonal complement][
  For nonempty $S subset.eq V$: #notation($S^perp$, meaning: [Orthogonal complement of $S$]) $= {x in V : ip(x, y) = 0 space forall y in S}$ ("$S$ perp").
  $S^perp$ is always a subspace; ${0}^perp = V$, $V^perp = {0}$.
]

#thm[6.6 — Orthogonal decomposition][
  $W$ a finite-dimensional subspace of an inner product space $V$, $y in V$. Then $exists!$ $u in W$, $z in W^perp$ with
  $y = u + z$. Furthermore, if ${v_1, dots, v_k}$ is an orthonormal basis for $W$, then $u = sum_(i=1)^k ip(y, v_i) v_i$.
]
#proof[
  Set $u = sum ip(y, v_i) v_i in W$ and $z = y - u$. For each $j$: $ip(z, v_j) = ip(y, v_j) - ip(y, v_j) = 0$, so $z$ is
  orthogonal to a basis of $W$, hence $z in W^perp$. Uniqueness: if $u + z = u' + z'$, then
  $u - u' = z' - z in W inter W^perp = {0}$ ($x in W inter W^perp => ip(x, x) = 0$).
]

#cor[6.6 Cor. — Closest vector; orthogonal projection][
  In the setting of Thm 6.6, $u$ is the unique vector in $W$ closest to $y$: $forall x in W$, $norm(y - x) >= norm(y - u)$, with
  equality $<=> x = u$. This $u$ is the _orthogonal projection_ of $y$ on $W$.
]
#proof[
  For $x in W$: $u - x in W$ and $z in W^perp$, so (Pythagoras) $norm(y - x)^2 = norm((u - x) + z)^2 = norm(u - x)^2 + norm(z)^2
  >= norm(z)^2 = norm(y - u)^2$, with equality $<=> norm(u - x) = 0$.
]

#thm[6.7 — Extending orthonormal sets; $dim W^perp$][
  $V$ an inner product space with $dim(V) = n$, $S = {v_1, dots, v_k}$ orthonormal.
  + $S$ can be extended to an orthonormal basis ${v_1, dots, v_k, v_(k+1), dots, v_n}$ for $V$.
  + If $W = span(S)$, then $S_1 = {v_(k+1), dots, v_n}$ is an orthonormal basis for $W^perp$ (notation of (a)).
  + If $W$ is any subspace of $V$, then $dim(V) = dim(W) + dim(W^perp)$.
]
#proof[
  (a) $S$ is independent; extend it to a basis (Cor. 2 to 1.10) and apply Gram–Schmidt — the first $k$ vectors are unchanged
  since they are already orthonormal — then normalize the rest.
  (b) $S_1$ is orthonormal (so independent) and $S_1 subset.eq W^perp$. For $x in W^perp$, $x = sum_(i=1)^n ip(x, v_i) v_i$ (6.5)
  with $ip(x, v_i) = 0$ for $i <= k$, so $x in span(S_1)$.
  (c) Take an orthonormal basis of $W$ (6.5; trivial if $W = {0}$) and apply (a), (b): $n = k + (n - k)$.
]

#prop[§6.2 — Further facts (exercises)][
  $W$ a subspace of finite-dimensional inner product space $V$:
  + $V = W plus.o W^perp$, and $(W^perp)^perp = W$.
  + (Bessel's inequality) If ${v_1, dots, v_k}$ is orthonormal, then $norm(y)^2 >= sum_(i=1)^k abs(ip(y, v_i))^2$ $forall y in V$.
  + (Parseval's identity) If $beta = {v_1, dots, v_n}$ is an orthonormal basis, then $ip(x, y) = sum_i ip(x, v_i) conj(ip(y, v_i))$;
    in particular $norm(x)^2 = sum_i abs(ip(x, v_i))^2$.
]
#proof[
  (a) Thm 6.6 gives $V = W + W^perp$, and $W inter W^perp = {0}$. Clearly $W subset.eq (W^perp)^perp$, and by 6.7(c) both have
  dimension $n - dim W^perp = dim W$. (b) With $u$ the projection onto $W = span{v_i}$ and $z = y - u$:
  $norm(y)^2 = norm(u)^2 + norm(z)^2 >= norm(u)^2 = sum abs(ip(y, v_i))^2$. (c) Substitute the expansions of Thm 6.5.
]

== 6.3 The Adjoint of a Linear Operator

#thm[6.8 — Riesz representation (finite-dimensional)][
  $V$ a finite-dimensional inner product space over $F$, $g: V -> F$ linear $=>$ $exists!$ $y in V$ with $g(x) = ip(x, y)$
  $forall x in V$.
]
#proof[
  Let $beta = {v_1, dots, v_n}$ be an orthonormal basis and $y = sum_i conj(g(v_i)) v_i$. Then $h(x) = ip(x, y)$ is linear and
  $h(v_j) = sum_i g(v_i) ip(v_j, v_i) = g(v_j)$, so $h = g$ (Cor. to 2.6). Uniqueness: Thm 6.1(e).
]

#thm[6.9 — Existence of the adjoint][
  $V$ a finite-dimensional inner product space, $T$ a linear operator on $V$ $=>$ $exists!$ function $T^*: V -> V$ with
  $ip(T(x), y) = ip(x, T^*(y))$ $forall x, y in V$. Furthermore $T^*$ is linear.
]
#proof[
  Fix $y$. $x |-> ip(T(x), y)$ is linear, so by 6.8 $exists!$ $y'$ with $ip(T(x), y) = ip(x, y')$; define $T^*(y) = y'$.
  Linear: $ip(x, T^*(c y_1 + y_2)) = ip(T(x), c y_1 + y_2) = conj(c) ip(x, T^*(y_1)) + ip(x, T^*(y_2))
  = ip(x, c T^*(y_1) + T^*(y_2))$ $forall x$; use 6.1(e). Unique: any $U$ with the same property has
  $ip(x, U(y)) = ip(x, T^*(y))$ $forall x$, so $U(y) = T^*(y)$.
]

#def[Adjoint of an operator][
  The operator #notation($T^*$, meaning: [Adjoint of $T$]) of Thm 6.9 is the _adjoint_ of $T$. Also $ip(x, T(y)) = ip(T^*(x), y)$ (conjugate both sides).
  In infinite dimensions an adjoint need not exist; when it does, it is defined by the same identity.
]

#thm[6.10 — Matrix of the adjoint][
  $V$ finite-dimensional with orthonormal basis $beta$, $T$ a linear operator on $V$ $=>$ $[T^*]_beta = ([T]_beta)^*$.
]
#proof[
  Let $A = [T]_beta$, $B = [T^*]_beta$, $beta = {v_1, dots, v_n}$. By Cor. to 6.5,
  $B_(i j) = ip(T^*(v_j), v_i) = conj(ip(v_i, T^*(v_j))) = conj(ip(T(v_i), v_j)) = conj(A_(j i)) = (A^*)_(i j)$.
]

#cor[6.10 Cor. — $L_(A^*) = (L_A)^*$][
  For $A in M_(n times n) (F)$: $L_(A^*) = (L_A)^*$.
]
#proof[The standard ordered basis $beta$ of $F^n$ is orthonormal, so $[(L_A)^*]_beta = ([L_A]_beta)^* = A^* = [L_(A^*)]_beta$.]

#thm[6.11 — Algebra of adjoints][
  $V$ an inner product space; $T, U$ linear operators on $V$ having adjoints. Then
  + $T + U$ has an adjoint, and $(T + U)^* = T^* + U^*$.
  + $c T$ has an adjoint, and $(c T)^* = conj(c) T^*$ $forall c in F$.
  + $T U$ has an adjoint, and $(T U)^* = U^* T^*$.
  + $T^*$ has an adjoint, and $T^(**) = T$.
  + $I$ has an adjoint, and $I^* = I$.
]
#proof[
  Verify the defining identity and use uniqueness (6.1(e)):
  (a) $ip((T + U) x, y) = ip(x, T^* y) + ip(x, U^* y) = ip(x, (T^* + U^*) y)$.
  (b) $ip(c T x, y) = c ip(x, T^* y) = ip(x, conj(c) T^* y)$.
  (c) $ip(T U x, y) = ip(U x, T^* y) = ip(x, U^* T^* y)$.
  (d) $ip(T^* x, y) = conj(ip(y, T^* x)) = conj(ip(T y, x)) = ip(x, T y)$.
  (e) Trivial.
]

#cor[6.11 Cor. — Matrix version][
  $A, B in M_(n times n) (F)$:
  + $(A + B)^* = A^* + B^*$
  + $(c A)^* = conj(c) A^*$ $forall c in F$
  + $(A B)^* = B^* A^*$
  + $A^(**) = A$
  + $I^* = I$
]
#proof[
  Via $L$: e.g. $L_((A B)^*) = (L_(A B))^* = (L_A L_B)^* = (L_B)^* (L_A)^* = L_(B^*) L_(A^*) = L_(B^* A^*)$ (6.10 Cor., 6.11, 2.15).
  (Or directly from the entries.)
]

#prop[§6.3 — Least squares setup][
  Given data $(t_1, y_1), dots, (t_m, y_m)$, the line $y = c t + d$ minimizing $E = sum_i (y_i - c t_i - d)^2$ is found by
  minimizing $E = norm(y - A x)^2$, where $A$ has rows $(t_i, 1)$, $x = (c, d)^t$, $y = (y_1, dots, y_m)^t$.
  Notation: $ip(x, y)_n$ is the standard inner product on $F^n$; note $ip(x, y)_n = y^* x$.
]

#lemma[§6.3 Lemma 1 — Moving $A$ across][
  $A in M_(m times n) (F)$, $x in F^n$, $y in F^m$ $=>$ $ip(A x, y)_m = ip(x, A^* y)_n$.
]
#proof[$ip(A x, y)_m = y^* A x = (A^* y)^* x = ip(x, A^* y)_n$.]

#lemma[§6.3 Lemma 2 — $rank(A^* A) = rank(A)$][
  $A in M_(m times n) (F)$ $=> rank(A^* A) = rank(A)$.
]
#proof[
  Both have $n$ columns, so by the Dimension Theorem it suffices that $A^* A x = 0 <=> A x = 0$. ($<==$) clear.
  ($=>$) $0 = ip(A^* A x, x)_n = ip(A x, A x)_m$ (Lemma 1, $A^(**) = A$), so $A x = 0$.
]

#cor[§6.3 Lemma 2 Cor. — $A^* A$ invertible][
  $A in M_(m times n) (F)$ with $rank(A) = n$ $=> A^* A$ is invertible.
]
#proof[$A^* A$ is $n times n$ of rank $n$.]

#thm[6.12 — Least squares][
  $A in M_(m times n) (F)$, $y in F^m$. Then $exists x_0 in F^n$ with $(A^* A) x_0 = A^* y$ and $norm(A x_0 - y) <= norm(A x - y)$
  $forall x in F^n$. Furthermore, if $rank(A) = n$, then $x_0 = (A^* A)^(-1) A^* y$.
  ($A^* A x = A^* y$: the _normal equations_.)
]
#proof[
  Let $W = R(L_A) = {A x : x in F^n}$. By Cor. to 6.6 there is a unique vector of $W$ closest to $y$; call it $A x_0$. Then
  $norm(A x_0 - y) <= norm(A x - y)$ $forall x$, and $A x_0 - y in W^perp$ (6.6). So $forall x$:
  $0 = ip(A x, A x_0 - y)_m = ip(x, A^*(A x_0 - y))_n$ (Lemma 1), hence $A^*(A x_0 - y) = 0$, i.e. $A^* A x_0 = A^* y$.
  If $rank(A) = n$, $A^* A$ is invertible (Cor. to Lemma 2).
]

#def[Minimal solution][
  A solution $s$ of $A x = b$ is a _minimal solution_ if $norm(s) <= norm(u)$ for every solution $u$.
]

#thm[6.13 — Minimal solutions][
  $A in M_(m times n) (F)$, $b in F^m$, and $A x = b$ consistent. Then
  + There is exactly one minimal solution $s$ of $A x = b$, and $s in R(L_(A^*))$.
  + $s$ is the only solution of $A x = b$ lying in $R(L_(A^*))$; in fact, if $u$ satisfies $(A A^*) u = b$, then $s = A^* u$.
]
#proof[
  Let $W = R(L_(A^*))$. Claim $W^perp = N(L_A)$: $x in W^perp <=> ip(x, A^* y) = 0$ $forall y <=> ip(A x, y) = 0$ $forall y
  <=> A x = 0$. Take any solution $v$ and decompose $v = s + z$, $s in W$, $z in W^perp$ (6.6). Then $A s = A v - A z = b$,
  so $s$ is a solution in $W$. Every solution is $u = s + z'$ with $z' in N(L_A) = W^perp$ (3.9), so
  $norm(u)^2 = norm(s)^2 + norm(z')^2 >= norm(s)^2$, with equality iff $z' = 0$: (a).
  (b) If $s' in W$ is another solution, $s' - s in W inter W^perp = {0}$. If $A A^* u = b$, then $A^* u in W$ solves the
  system, so $A^* u = s$.
]

#def[Adjoint of $T: V -> W$ (§6.3 exercises)][
  For $T: V -> W$ linear between finite-dimensional inner product spaces (inner products $ip(dot, dot)_1, ip(dot, dot)_2$), the
  _adjoint_ $T^*: W -> V$ is the unique function with $ip(T(x), y)_2 = ip(x, T^*(y))_1$ $forall x in V, y in W$. It is linear,
  and $[T^*]_gamma^beta = ([T]_beta^gamma)^*$ for orthonormal $beta, gamma$.
]

== 6.4 Normal and Self-Adjoint Operators

#lemma[§6.4 Lemma — Eigenvectors of $T^*$][
  $T$ a linear operator on finite-dimensional inner product space $V$. If $T$ has an eigenvector, then so does $T^*$.
]
#proof[
  Let $T(v) = lambda v$, $v != 0$. $forall x$: $0 = ip((T - lambda I) v, x) = ip(v, (T^* - conj(lambda) I) x)$, so $v perp R(T^* - conj(lambda) I)$.
  Since $v != 0$, $v in.not R(T^* - conj(lambda) I)$, so $T^* - conj(lambda) I$ is not onto, hence not 1-1 (2.5):
  $exists x != 0$ with $T^*(x) = conj(lambda) x$.
]

#thm[6.14 — Schur][
  $T$ a linear operator on finite-dimensional inner product space $V$ whose characteristic polynomial splits $=>$
  $exists$ an orthonormal basis $beta$ for $V$ such that $[T]_beta$ is upper triangular.
]
#proof[
  Induction on $n = dim V$; $n = 1$ trivial. Since $f_T$ splits, $T$ has an eigenvector, so by the Lemma $T^*$ has a unit
  eigenvector $z$: $T^*(z) = lambda z$. Let $W = span({z})^perp$; $dim W = n - 1$ (6.7(c)). $W$ is $T$-invariant: for $y in W$,
  $ip(T(y), z) = ip(y, T^*(z)) = conj(lambda) ip(y, z) = 0$. $f_(T_W)$ divides $f_T$ (5.20), so it splits; by induction
  $W$ has an orthonormal basis $gamma$ with $[T_W]_gamma$ upper triangular. Then $beta = gamma union {z}$ (with $z$ last) is an
  orthonormal basis of $V$ and $[T]_beta = mat([T_W]_gamma, *; O, *)$ is upper triangular.
]

#def[Normal][
  $T$ a linear operator on an inner product space $V$ is _normal_ if $T T^* = T^* T$. An $n times n$ real or complex matrix $A$
  is _normal_ if $A A^* = A^* A$. For orthonormal $beta$: $T$ normal $<=> [T]_beta$ normal (6.10).
]

#thm[6.15 — Properties of normal operators][
  $V$ an inner product space, $T$ a normal operator on $V$. Then
  + $norm(T(x)) = norm(T^*(x))$ $forall x in V$.
  + $T - c I$ is normal $forall c in F$.
  + If $T(x) = lambda x$, then $T^*(x) = conj(lambda) x$ (eigenvectors of $T$ are eigenvectors of $T^*$, with eigenvalue $conj(lambda)$).
  + If $lambda_1 != lambda_2$ are eigenvalues of $T$ with eigenvectors $x_1, x_2$, then $x_1 perp x_2$.
]
#proof[
  (a) $norm(T x)^2 = ip(T^* T x, x) = ip(T T^* x, x) = norm(T^* x)^2$.
  (b) $(T - c I)(T - c I)^* = T T^* - conj(c) T - c T^* + abs(c)^2 I$ and $(T - c I)^*(T - c I) = T^* T - c T^* - conj(c) T + abs(c)^2 I$;
  equal since $T T^* = T^* T$.
  (c) $U = T - lambda I$ is normal with $U(x) = 0$, so by (a) $0 = norm(U^* x) = norm((T^* - conj(lambda) I) x)$.
  (d) $lambda_1 ip(x_1, x_2) = ip(T x_1, x_2) = ip(x_1, T^* x_2) = ip(x_1, conj(lambda_2) x_2) = lambda_2 ip(x_1, x_2)$, and
  $lambda_1 != lambda_2$.
]

#thm[6.16 — Spectral criterion over $CC$][
  $T$ a linear operator on finite-dimensional _complex_ inner product space $V$. $T$ is normal $<=>$ $exists$ an orthonormal
  basis for $V$ consisting of eigenvectors of $T$.
]
#proof[
  ($=>$) Over $CC$, $f_T$ splits (fundamental theorem of algebra), so Schur gives orthonormal $beta = {v_1, dots, v_n}$ with
  $A = [T]_beta$ upper triangular. $v_1$ is an eigenvector. Induct: if $v_1, dots, v_(k-1)$ are eigenvectors, with
  $T(v_j) = lambda_j v_j$, then $T^*(v_j) = conj(lambda_j) v_j$ (6.15(c)), so for $j < k$:
  $A_(j k) = ip(T(v_k), v_j) = ip(v_k, T^*(v_j)) = lambda_j ip(v_k, v_j) = 0$. Upper triangularity then gives $T(v_k) = A_(k k) v_k$.
  ($<==$) $[T]_beta = D$ is diagonal and $[T^*]_beta = D^*$ is diagonal; diagonal matrices commute, so $T T^* = T^* T$.
  (Fails over $RR$: a rotation of $RR^2$ is normal with no eigenvectors; also fails in infinite dimensions.)
]

#def[Self-adjoint (Hermitian)][
  $T$ a linear operator on an inner product space is _self-adjoint_ (_Hermitian_) if $T = T^*$. An $n times n$ real or complex
  matrix $A$ is _self-adjoint_ if $A = A^*$. For orthonormal $beta$: $T$ self-adjoint $<=> [T]_beta$ self-adjoint.
  Real case: self-adjoint $<=>$ symmetric. Self-adjoint $=>$ normal.
]

#lemma[§6.4 Lemma — Self-adjoint spectra][
  $T$ self-adjoint on finite-dimensional inner product space $V$. Then
  + Every eigenvalue of $T$ is real.
  + If $V$ is a real inner product space, the characteristic polynomial of $T$ splits.
]
#proof[
  (a) $T$ is normal, so $T(x) = lambda x$ ($x != 0$) gives $lambda x = T(x) = T^*(x) = conj(lambda) x$ (6.15(c)); thus $lambda = conj(lambda)$.
  (b) Let $A = [T]_beta$ for an orthonormal $beta$; $A = A^*$. View $A$ as a complex matrix: $L_A$ on $CC^n$ is self-adjoint
  ($[L_A]_gamma = A$ for the orthonormal standard basis $gamma$). Its characteristic polynomial splits over $CC$ into factors
  $(t - lambda_i)$, each $lambda_i in RR$ by (a). It equals $det(A - t I) = f_T (t)$, so $f_T$ splits over $RR$.
]

#thm[6.17 — Spectral criterion over $RR$][
  $T$ a linear operator on finite-dimensional _real_ inner product space $V$. $T$ is self-adjoint $<=>$ $exists$ an orthonormal
  basis $beta$ for $V$ consisting of eigenvectors of $T$.
]
#proof[
  ($=>$) $f_T$ splits (Lemma (b)); Schur gives orthonormal $beta$ with $A = [T]_beta$ upper triangular. Then
  $A^* = [T^*]_beta = [T]_beta = A$, so $A$ is both upper and lower triangular, i.e. diagonal: $beta$ consists of eigenvectors.
  ($<==$) $[T]_beta = D$ diagonal with real entries, so $[T^*]_beta = D^* = D = [T]_beta$, hence $T^* = T$.
]

#def[Positive definite / semidefinite (§6.4 exercises)][
  A linear operator $T$ on a finite-dimensional inner product space is _positive definite_ [_positive semidefinite_] if $T$ is
  self-adjoint and $ip(T(x), x) > 0$ [$>= 0$] $forall x != 0$. An $n times n$ matrix $A$ is positive definite [semidefinite] if
  $L_A$ is.
]

#definitions-index()
