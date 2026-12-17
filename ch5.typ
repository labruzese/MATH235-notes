#import "notes.typ": *
#import "functions.typ": *

= 5 Diagonalization

(§5.3, Matrix Limits and Markov Chains, is omitted.)

== 5.1 Eigenvalues and Eigenvectors

#def[Diagonalizable][
  A linear operator $T$ on finite-dimensional $V$ is _diagonalizable_ if $exists$ an ordered basis $beta$ for $V$ such that
  $[T]_beta$ is a diagonal matrix. A square matrix $A$ is _diagonalizable_ if $L_A$ is diagonalizable.
]

#def[Eigenvector, eigenvalue][
  $T$ a linear operator on $V$. A _nonzero_ $v in V$ is an _eigenvector_ of $T$ if $exists lambda in F$ with $T(v) = lambda v$;
  $lambda$ is the _eigenvalue_ corresponding to $v$.
  For $A in M_(n times n) (F)$: a nonzero $v in F^n$ is an eigenvector of $A$ if it is an eigenvector of $L_A$, i.e.
  $A v = lambda v$; $lambda$ is an eigenvalue of $A$.
]

#thm[5.1 — Diagonalizable ⟺ basis of eigenvectors][
  A linear operator $T$ on finite-dimensional $V$ is diagonalizable $<=>$ $exists$ an ordered basis $beta$ for $V$ consisting
  of eigenvectors of $T$. Furthermore, if $beta = {v_1, dots, v_n}$ is such a basis and $D = [T]_beta$, then $D$ is diagonal
  and $D_(j j)$ is the eigenvalue corresponding to $v_j$.
]
#proof[
  For any ordered basis $beta = {v_1, dots, v_n}$: $[T]_beta = D$ is diagonal $<=>$ $T(v_j) = sum_i D_(i j) v_i = D_(j j) v_j$
  $forall j$ $<=>$ each $v_j$ (nonzero, being a basis vector) is an eigenvector with eigenvalue $D_(j j)$.
]

#cor[5.1 Cor. — Matrix version][
  $A in M_(n times n) (F)$ is diagonalizable $<=>$ $exists$ an ordered basis for $F^n$ of eigenvectors of $A$. If
  ${v_1, dots, v_n}$ is such a basis and $Q$ is the matrix with $j$-th column $v_j$, then $D = Q^(-1) A Q$ is diagonal
  and $D_(j j)$ is the eigenvalue of $v_j$. So $A$ is diagonalizable $<=>$ $A$ is similar to a diagonal matrix.
]
#proof[Thm 5.1 applied to $L_A$, together with Cor. to Thm 2.23.]

#thm[5.2 — Eigenvalues are roots of $det(A - t I)$][
  $A in M_(n times n) (F)$. $lambda in F$ is an eigenvalue of $A$ $<=>$ $det(A - lambda I_n) = 0$.
]
#proof[
  $lambda$ is an eigenvalue $<=> exists v != 0$ with $(A - lambda I) v = 0$ $<=> N(L_(A - lambda I)) != {0}$
  $<=> A - lambda I$ not invertible (2.4, 2.5) $<=> det(A - lambda I) = 0$ (Cor. to 4.7).
]

#def[Characteristic polynomial (matrix)][
  For $A in M_(n times n) (F)$: $f(t) = det(A - t I_n)$ is the _characteristic polynomial_ of $A$.
  (Thm 5.2: the eigenvalues of $A$ are exactly the zeros of $f$ in $F$.)
]

#def[Characteristic polynomial (operator)][
  $T$ a linear operator on $n$-dimensional $V$ with ordered basis $beta$, $A = [T]_beta$. The _characteristic polynomial_
  of $T$ is that of $A$: $f(t) = det(A - t I_n)$, also written #notation($det(T - t I)$, meaning: [Characteristic polynomial of $T$]). Independent of $beta$: if
  $B = Q^(-1) A Q$ then $det(B - t I) = det(Q^(-1)(A - t I) Q) = det(A - t I)$. (Similar matrices have the same
  characteristic polynomial.)
]

#prop[§5.1 — Operators vs. matrices][
  $T$ on finite-dimensional $V$ with ordered basis $beta$. $v$ is an eigenvector of $T$ with eigenvalue $lambda$ $<=>$
  $[v]_beta$ is an eigenvector of $[T]_beta$ with eigenvalue $lambda$. In particular $lambda$ is an eigenvalue of $T$ $<=>$
  $det([T]_beta - lambda I) = 0$.
]
#proof[$[T(v)]_beta = [T]_beta [v]_beta$ (2.14), and $phi_beta$ is an isomorphism, so $T(v) = lambda v <=> [T]_beta [v]_beta = lambda [v]_beta$.]

#thm[5.3 — Shape of the characteristic polynomial][
  $A in M_(n times n) (F)$.
  + The characteristic polynomial of $A$ has degree $n$ and leading coefficient $(-1)^n$.
  + $A$ has at most $n$ distinct eigenvalues.
]
#proof[
  (a) Induction on $n$ via expansion along row 1 of $A - t I$: the $j = 1$ term is $(A_(11) - t) det(tilde(A)_(11) - t I_(n-1))$,
  of degree $n$ with leading coefficient $(-1)(-1)^(n-1) = (-1)^n$; for $j != 1$, deleting row 1 and column $j$ removes two
  diagonal entries, so those terms have degree $<= n - 2$.
  (b) A degree-$n$ polynomial has at most $n$ zeros.
]

#thm[5.4 — Eigenvectors as a null space][
  $T$ a linear operator on $V$, $lambda$ an eigenvalue of $T$. $v in V$ is an eigenvector of $T$ corresponding to $lambda$
  $<=>$ $v != 0$ and $v in N(T - lambda I)$.
]
#proof[$T(v) = lambda v <=> (T - lambda I)(v) = 0$.]

#def[Polynomial in an operator / matrix][
  For $g(t) = a_0 + a_1 t + dots.c + a_k t^k in P(F)$: $g(T) = a_0 I + a_1 T + dots.c + a_k T^k$ (with $T^j$ the $j$-fold
  composite, $T^0 = I$), and $g(A) = a_0 I + a_1 A + dots.c + a_k A^k$. Polynomials in the same $T$ commute.
]

== 5.2 Diagonalizability

#thm[5.5 — Eigenvectors for distinct eigenvalues are independent][
  $T$ a linear operator on $V$; $lambda_1, dots, lambda_k$ distinct eigenvalues of $T$. For each $i$, let $S_i$ be a finite
  linearly independent set of eigenvectors of $T$ corresponding to $lambda_i$. Then $S_1 union dots.c union S_k$ is linearly
  independent.
  In particular, eigenvectors $v_1, dots, v_k$ corresponding to distinct eigenvalues are linearly independent.
]
#proof[
  The $S_i$ are disjoint (an eigenvector has one eigenvalue). Induction on $k$; $k = 1$ is given. Suppose
  $sum_(i=1)^k sum_j a_(i j) v_(i j) = 0$ ($v_(i j) in S_i$). Apply $T - lambda_k I$, which kills $S_k$ and scales
  $v_(i j)$ by $lambda_i - lambda_k$: $sum_(i<k) sum_j a_(i j)(lambda_i - lambda_k) v_(i j) = 0$. By induction,
  $a_(i j)(lambda_i - lambda_k) = 0$, and $lambda_i != lambda_k$, so $a_(i j) = 0$ for $i < k$. Then $sum_j a_(k j) v_(k j) = 0$
  gives $a_(k j) = 0$ by independence of $S_k$.
]

#cor[5.5 Cor. — $n$ distinct eigenvalues][
  If $T$ on $n$-dimensional $V$ has $n$ distinct eigenvalues, then $T$ is diagonalizable. (Converse false: e.g. $I$.)
]
#proof[Choose an eigenvector for each eigenvalue: $n$ independent vectors (5.5), hence a basis (Cor. 2 to 1.10); apply 5.1.]

#def[Splits][
  $f(t) in P(F)$ _splits over $F$_ if $exists c, a_1, dots, a_n in F$ (not necessarily distinct) with
  $f(t) = c (t - a_1)(t - a_2) dots.c (t - a_n)$.
]

#thm[5.6 — Diagonalizable ⟹ splits][
  The characteristic polynomial of any diagonalizable linear operator on $V$ over $F$ splits over $F$.
]
#proof[
  $[T]_beta = D$ diagonal with entries $lambda_1, dots, lambda_n$ $=>$
  $f(t) = det(D - t I) = product (lambda_i - t) = (-1)^n product (t - lambda_i)$.
]

#def[(Algebraic) multiplicity][
  Let $lambda$ be an eigenvalue of $T$ (or $A$) with characteristic polynomial $f(t)$. The _multiplicity_ of $lambda$ is the
  largest positive integer $k$ such that $(t - lambda)^k$ divides $f(t)$.
]

#def[Eigenspace][
  $T$ a linear operator on $V$, $lambda$ an eigenvalue. The _eigenspace_ of $T$ for $lambda$ is
  #notation($E_lambda$, meaning: [Eigenspace of $lambda$]) $= {x in V : T(x) = lambda x} = N(T - lambda I_V)$. The eigenspace of a matrix $A$ is that of $L_A$.
  $E_lambda$ is a subspace consisting of $0$ and the eigenvectors for $lambda$;
  $dim(E_lambda) = nullity(T - lambda I) = n - rank(T - lambda I)$.
]

#thm[5.7 — $1 <= dim(E_lambda) <= $ multiplicity][
  $T$ on finite-dimensional $V$, $lambda$ an eigenvalue of multiplicity $m$ $=> 1 <= dim(E_lambda) <= m$.
]
#proof[
  $E_lambda$ contains an eigenvector, so $p = dim(E_lambda) >= 1$. Extend a basis ${v_1, dots, v_p}$ of $E_lambda$ to an ordered
  basis $beta$ of $V$. Then $[T]_beta = mat(lambda I_p, B; O, C)$, so (block triangular determinant)
  $f(t) = det mat((lambda - t) I_p, B; O, C - t I) = (lambda - t)^p det(C - t I)$. Thus $(t - lambda)^p | f(t)$, i.e. $p <= m$.
]

#thm[5.8 — Diagonalizability criterion][
  $T$ on finite-dimensional $V$ with characteristic polynomial that splits; $lambda_1, dots, lambda_k$ the distinct eigenvalues.
  + $T$ is diagonalizable $<=>$ the multiplicity of $lambda_i$ equals $dim(E_(lambda_i))$ $forall i$.
  + If $T$ is diagonalizable and $beta_i$ is an ordered basis for $E_(lambda_i)$ for each $i$, then
    $beta = beta_1 union dots.c union beta_k$ is an ordered basis for $V$ consisting of eigenvectors of $T$.
]
#proof[
  Let $m_i$ = multiplicity, $d_i = dim E_(lambda_i)$, $n = dim V$. Since $f$ splits with degree $n$, $sum m_i = n$.
  ($<==$, and (b)) If $m_i = d_i$ $forall i$: $beta = union.big beta_i$ is independent (5.5) with $sum d_i = sum m_i = n$ vectors,
  so it is a basis of eigenvectors, and $T$ is diagonalizable (5.1).
  ($=>$) Let $gamma$ be a basis of eigenvectors, $n_i = |gamma inter E_(lambda_i)|$. Then $n_i <= d_i$ (independent subset of
  $E_(lambda_i)$) and $d_i <= m_i$ (5.7), so $n = sum n_i <= sum d_i <= sum m_i = n$, forcing $sum (m_i - d_i) = 0$ with each
  term $>= 0$: $m_i = d_i$.
]

#prop[§5.2 — Test for diagonalization][
  $T$ on $n$-dimensional $V$ is diagonalizable $<=>$ both
  + the characteristic polynomial of $T$ splits, and
  + for each eigenvalue $lambda$, the multiplicity of $lambda$ equals $nullity(T - lambda I) = n - rank(T - lambda I)$.
  Same for $A in M_(n times n) (F)$ using $A - lambda I$. If so, $Q^(-1) A Q = D$ where the columns of $Q$ are the union of
  bases of the eigenspaces.
]

#def[Sum of subspaces][
  For subspaces $W_1, dots, W_k$ of $V$: #notation($sum_(i=1)^k W_i$, meaning: [Sum of subspaces]) $= W_1 + dots.c + W_k = {v_1 + dots.c + v_k : v_i in W_i}$,
  the smallest subspace of $V$ containing every $W_i$.
]

#def[Direct sum][
  Let $W, W_1, dots, W_k$ be subspaces of $V$ with $W_i subset.eq W$. $W$ is the _direct sum_ of $W_1, dots, W_k$,
  written $W =$ #notation($W_1 plus.o dots.c plus.o W_k$, meaning: [Direct sum of subspaces]), if
  $ W = sum_(i=1)^k W_i quad "and" quad W_j inter sum_(i != j) W_i = {0} space forall j. $
]

#thm[5.9 — Characterizations of direct sums][
  $W_1, dots, W_k$ subspaces of finite-dimensional $V$. TFAE:
  + $V = W_1 plus.o dots.c plus.o W_k$.
  + $V = sum W_i$, and $forall v_i in W_i$: $v_1 + dots.c + v_k = 0 => v_i = 0$ $forall i$.
  + Each $v in V$ can be written _uniquely_ as $v = v_1 + dots.c + v_k$ with $v_i in W_i$.
  + If $gamma_i$ is an ordered basis for $W_i$ ($1 <= i <= k$), then $gamma_1 union dots.c union gamma_k$ is an ordered basis for $V$.
  + $forall i$ $exists$ an ordered basis $gamma_i$ for $W_i$ such that $gamma_1 union dots.c union gamma_k$ is an ordered basis for $V$.
]
#proof[
  (a)$=>$(b): $sum v_i = 0 => -v_j = sum_(i != j) v_i in W_j inter sum_(i != j) W_i = {0}$.
  (b)$=>$(c): existence from $V = sum W_i$; if $sum v_i = sum w_i$ then $sum (v_i - w_i) = 0$, so $v_i = w_i$.
  (c)$=>$(d): $union.big gamma_i$ spans $V$. If $sum_i sum_j a_(i j) v_(i j) = 0$ ($v_(i j) in gamma_i$), put
  $w_i = sum_j a_(i j) v_(i j) in W_i$; $sum w_i = 0 = 0 + dots.c + 0$, so by uniqueness $w_i = 0$, and $a_(i j) = 0$ since
  $gamma_i$ is independent.
  (d)$=>$(e): each $W_i$ has a finite basis (1.11).
  (e)$=>$(a): $V = span(union.big gamma_i) = sum W_i$. If $v in W_j inter sum_(i != j) W_i$, writing $v$ in terms of $gamma_j$ and of
  $union.big_(i != j) gamma_i$ and subtracting gives a relation in the basis $union.big gamma_i$, so all coefficients vanish and $v = 0$.
]

#thm[5.10 — Diagonalizable ⟺ $V = plus.o.big E_lambda$][
  A linear operator $T$ on finite-dimensional $V$ is diagonalizable $<=>$ $V$ is the direct sum of the eigenspaces of $T$.
]
#proof[
  Let $lambda_1, dots, lambda_k$ be the distinct eigenvalues.
  ($=>$) By 5.8(b), the union of ordered bases $beta_i$ of $E_(lambda_i)$ is a basis of $V$; 5.9 (e)$=>$(a).
  ($<==$) Choose bases $gamma_i$ of $E_(lambda_i)$; by 5.9(d), $union.big gamma_i$ is a basis of $V$ of eigenvectors; apply 5.1.
]

== 5.4 Invariant Subspaces and the Cayley–Hamilton Theorem

#def[$T$-invariant subspace][
  $T$ a linear operator on $V$. A subspace $W subset.eq V$ is _$T$-invariant_ if $T(W) subset.eq W$, i.e. $T(v) in W$ $forall v in W$.
  Examples: ${0}$, $V$, $R(T)$, $N(T)$, $E_lambda$. Then $T_W: W -> W$, $T_W (v) = T(v)$, is a linear operator on $W$.
]

#def[$T$-cyclic subspace][
  $T$ a linear operator on $V$, $x in V$. The _$T$-cyclic subspace of $V$ generated by $x$_ is
  $W = span({x, T(x), T^2(x), dots})$. It is the smallest $T$-invariant subspace of $V$ containing $x$.
]

#thm[5.20 — $f_(T_W)$ divides $f_T$][
  $T$ on finite-dimensional $V$, $W$ a $T$-invariant subspace $=>$ the characteristic polynomial of $T_W$ divides that of $T$.
]
#proof[
  Extend an ordered basis $gamma = {v_1, dots, v_k}$ of $W$ to an ordered basis $beta$ of $V$. Invariance gives
  $[T]_beta = mat(B_1, B_2; O, B_3)$ with $B_1 = [T_W]_gamma$. Then
  $f_T (t) = det mat(B_1 - t I_k, B_2; O, B_3 - t I_(n-k)) = f_(T_W)(t) dot det(B_3 - t I_(n-k))$.
]

#thm[5.21 — Cyclic subspaces][
  $T$ on finite-dimensional $V$, $W$ the $T$-cyclic subspace generated by $v != 0$, $k = dim(W)$. Then
  + ${v, T(v), T^2(v), dots, T^(k-1)(v)}$ is a basis for $W$.
  + If $a_0 v + a_1 T(v) + dots.c + a_(k-1) T^(k-1)(v) + T^k (v) = 0$, then the characteristic polynomial of $T_W$ is
    $ f(t) = (-1)^k (a_0 + a_1 t + dots.c + a_(k-1) t^(k-1) + t^k). $
]
#proof[
  (a) Let $j$ be largest such that $beta = {v, T(v), dots, T^(j-1)(v)}$ is independent ($j >= 1$ as $v != 0$; $j$ exists since
  $dim V < oo$). Then $T^j (v) in Z := span(beta)$ (Thm 1.7), so $Z$ is $T$-invariant (applying $T$ to $sum_(i<j) c_i T^i (v)$
  lands in $Z$). $Z$ is $T$-invariant and contains $v$, so $W subset.eq Z subset.eq W$: $beta$ is a basis of $W$, $j = k$.
  (b) In the basis of (a), $T(T^i v) = T^(i+1) v$ for $i < k - 1$ and $T(T^(k-1) v) = -sum a_i T^i v$, so
  $ [T_W]_beta = mat(0, 0, dots.c, 0, -a_0; 1, 0, dots.c, 0, -a_1; 0, 1, dots.c, 0, -a_2; dots.v, , dots.down, , dots.v; 0, 0, dots.c, 1, -a_(k-1)), $
  whose characteristic polynomial is $(-1)^k (a_0 + a_1 t + dots.c + t^k)$ (induction on $k$, expanding along row 1).
]

#thm[5.22 — Cayley–Hamilton][
  $T$ a linear operator on finite-dimensional $V$ with characteristic polynomial $f(t)$ $=>$ $f(T) = T_0$, the zero
  transformation. ("$T$ satisfies its characteristic equation.")
]
#proof[
  Show $f(T)(v) = 0$ $forall v$. Trivial for $v = 0$. For $v != 0$, let $W$ be the $T$-cyclic subspace generated by $v$,
  $k = dim W$. By 5.21(a), $T^k (v) = -sum_(i<k) a_i T^i (v)$ for some $a_i$; by 5.21(b), $g(t) = (-1)^k (a_0 + dots.c + t^k)$
  is the characteristic polynomial of $T_W$, and $g(T)(v) = (-1)^k (a_0 v + dots.c + a_(k-1) T^(k-1) v + T^k v) = 0$.
  By 5.20, $f = q g$ for some polynomial $q$, so $f(T)(v) = q(T)(g(T)(v)) = q(T)(0) = 0$.
]

#cor[5.22 Cor. — Cayley–Hamilton for matrices][
  $A in M_(n times n) (F)$ with characteristic polynomial $f(t)$ $=>$ $f(A) = O$.
]
#proof[$f$ is also the characteristic polynomial of $L_A$, so $L_(f(A)) = f(L_A) = T_0$, hence $f(A) = O$ (2.15).]

#thm[5.23 — Characteristic polynomial over an invariant direct sum][
  $T$ on finite-dimensional $V$ with $V = W_1 plus.o dots.c plus.o W_k$, each $W_i$ $T$-invariant. If $f_i (t)$ is the characteristic
  polynomial of $T_(W_i)$, then $f_1 (t) dot f_2 (t) dots.c f_k (t)$ is the characteristic polynomial of $T$.
]
#proof[
  Induction on $k$. For $k = 2$: with ordered bases $beta_1, beta_2$ of $W_1, W_2$, $beta = beta_1 union beta_2$ is a basis of $V$ (5.9),
  and invariance gives $[T]_beta = mat(B_1, O; O, B_2)$, $B_i = [T_(W_i)]_(beta_i)$. So
  $det([T]_beta - t I) = det(B_1 - t I) det(B_2 - t I) = f_1 (t) f_2 (t)$.
  For $k > 2$: $W = W_1 plus.o dots.c plus.o W_(k-1)$ is $T$-invariant and $V = W plus.o W_k$; apply $k = 2$, then induction to $T_W$.
]

#def[Direct sum of matrices][
  For $B_1 in M_(m times m) (F)$, $B_2 in M_(n times n) (F)$: #notation($B_1 plus.o B_2$, meaning: [Direct sum (block diagonal) of matrices]) $= mat(B_1, O; O, B_2) in M_((m+n) times (m+n)) (F)$.
  Recursively, $B_1 plus.o dots.c plus.o B_k = (B_1 plus.o dots.c plus.o B_(k-1)) plus.o B_k$ (block diagonal with blocks $B_1, dots, B_k$).
]

#thm[5.24 — Block diagonal matrix of $T$][
  $T$ on finite-dimensional $V$; $W_1, dots, W_k$ $T$-invariant with $V = W_1 plus.o dots.c plus.o W_k$; $beta_i$ an ordered basis of $W_i$,
  $beta = beta_1 union dots.c union beta_k$. If $A = [T]_beta$ and $B_i = [T_(W_i)]_(beta_i)$, then $A = B_1 plus.o B_2 plus.o dots.c plus.o B_k$.
]
#proof[
  $beta$ is a basis (5.9(d)). For $v in beta_i$, $T(v) = T_(W_i)(v) in W_i$ is a combination of $beta_i$ only, with coefficients
  the corresponding column of $B_i$; all other coordinates are $0$.
]

#definitions-index()
