#import "notes.typ": *
#import "functions.typ": *

= 4 Determinants

== 4.1 Determinants of Order 2

#def[Determinant of a $2 times 2$ matrix][
  For $A = mat(a, b; c, d) in M_(2 times 2) (F)$: #notation($det(A)$, meaning: [Determinant of $A$]) $= |A| = a d - b c$.
  Note: $det$ is _not_ linear on $M_(2 times 2) (F)$ (in general $det(A + B) != det(A) + det(B)$).
]

#thm[4.1 — Linear in each row ($n = 2$)][
  $det: M_(2 times 2) (F) -> F$ is linear in each row when the other row is held fixed: $forall u, v, w in F^2$, $k in F$,
  $ det mat(u + k v; w) = det mat(u; w) + k det mat(v; w), quad det mat(w; u + k v) = det mat(w; u) + k det mat(w; v). $
]
#proof[
  With $u = (a_1, a_2)$, $v = (b_1, b_2)$, $w = (c_1, c_2)$:
  $(a_1 + k b_1) c_2 - (a_2 + k b_2) c_1 = (a_1 c_2 - a_2 c_1) + k (b_1 c_2 - b_2 c_1)$. The second row is analogous.
]

#thm[4.2 — Invertibility via $det$ ($n = 2$)][
  $A in M_(2 times 2) (F)$. $det(A) != 0 <=> A$ is invertible. In that case
  $ A^(-1) = 1/det(A) mat(A_(22), -A_(12); -A_(21), A_(11)). $
]
#proof[
  If $det(A) != 0$, multiply out to check $A M = M A = I$ for the displayed $M$.
  If $A$ is invertible, $rank(A) = 2$, so some entry of column 1 is nonzero; say $A_(11) != 0$. Adding $-A_(21)/A_(11)$
  times row 1 to row 2 gives $mat(A_(11), A_(12); 0, A_(22) - A_(12) A_(21) / A_(11))$, still of rank 2, so
  $A_(22) - A_(12) A_(21)/A_(11) != 0$; multiplying by $A_(11)$, $det(A) != 0$. The case $A_(21) != 0$ is symmetric.
]

#def[Orientation; area of a parallelogram][
  For an ordered basis $beta = {u, v}$ of $RR^2$: the _orientation_ is
  $O mat(u; v) = det mat(u; v) \/ abs(det mat(u; v)) = plus.minus 1$ ($+1$: right-handed). Then
  $ det mat(u; v) = O mat(u; v) dot A mat(u; v), $
  where $A mat(u; v)$ is the area of the parallelogram with sides $u, v$. So the area is $abs(det mat(u; v))$.
]

== 4.2 Determinants of Order $n$

#def[Minor matrix $tilde(A)_(i j)$][
  For $A in M_(n times n) (F)$, $n >= 2$: #notation($tilde(A)_(i j)$, meaning: [$A$ minus row $i$ and column $j$]) is the $(n-1) times (n-1)$ matrix obtained from $A$ by
  deleting row $i$ and column $j$.
]

#def[Determinant of an $n times n$ matrix; cofactor][
  For $A in M_(n times n) (F)$: if $n = 1$, $det(A) = A_(11)$. For $n >= 2$, recursively
  $ det(A) = sum_(j=1)^n (-1)^(1+j) A_(1 j) det(tilde(A)_(1 j)). $
  The scalar #notation($c_(i j)$, meaning: [$(i, j)$-cofactor]) $= (-1)^(i+j) det(tilde(A)_(i j))$ is the _cofactor_ of the entry of $A$ in row $i$,
  column $j$. So $det(A) = A_(11) c_(11) + dots.c + A_(1 n) c_(1 n)$ (_cofactor expansion along the first row_).
  Agrees with §4.1 for $n = 2$. Also $det(I_n) = 1$.
]

#thm[4.3 — $det$ is linear in each row][
  $det: M_(n times n) (F) -> F$ is a linear function of each row when the other rows are held fixed: for $1 <= r <= n$,
  rows $a_i$ ($i != r$), $u, v in F^n$, $k in F$,
  $ det mat(dots.v; a_(r-1); u + k v; a_(r+1); dots.v) = det mat(dots.v; a_(r-1); u; a_(r+1); dots.v)
  + k det mat(dots.v; a_(r-1); v; a_(r+1); dots.v). $
]
#proof[
  Induction on $n$; $n = 1$ is trivial. Let $A, B, C$ have row $r$ equal to $u + k v$, $u$, $v$ (other rows equal).
  If $r = 1$: $tilde(A)_(1 j) = tilde(B)_(1 j) = tilde(C)_(1 j)$ and $A_(1 j) = B_(1 j) + k C_(1 j)$; expand along row 1.
  If $r > 1$: $A_(1 j) = B_(1 j) = C_(1 j)$, and $tilde(A)_(1 j), tilde(B)_(1 j), tilde(C)_(1 j)$ differ only in one row, which
  is (row $r$ with column $j$ deleted); by induction $det tilde(A)_(1 j) = det tilde(B)_(1 j) + k det tilde(C)_(1 j)$. Sum over $j$.
]

#cor[4.3 Cor. — Zero row][
  If $A in M_(n times n) (F)$ has a row of zeros, then $det(A) = 0$.
]
#proof[Writing the zero row as $0 + 1 dot 0$, Thm 4.3 gives $det(A) = det(A) + det(A)$, so $det(A) = 0$.]

#lemma[§4.2 Lemma — Row equal to a standard vector][
  $B in M_(n times n) (F)$, $n >= 2$. If row $i$ of $B$ equals $e_k$ ($1 <= k <= n$), then $det(B) = (-1)^(i+k) det(tilde(B)_(i k))$.
]
#proof[
  Induction on $n$; $n = 2$ is a direct check. If $i = 1$ it is the definition (only the $j = k$ term survives).
  For $i > 1$, expand along row 1: $det B = sum_j (-1)^(1+j) B_(1 j) det tilde(B)_(1 j)$. For $j = k$, $tilde(B)_(1 k)$ has a zero row,
  so that term is $0$. For $j != k$, row $i - 1$ of $tilde(B)_(1 j)$ is a standard vector ($e_(k-1)$ if $j < k$, $e_k$ if $j > k$), so by
  induction $det tilde(B)_(1 j) = (-1)^((i-1) + (k-1)) det C_j$ resp. $(-1)^((i-1)+k) det C_j$, where $C_j$ deletes rows $1, i$ and
  columns $j, k$ from $B$. Collecting signs,
  $det B = (-1)^(i+k) [sum_(j<k) (-1)^(1+j) B_(1 j) det C_j + sum_(j>k) (-1)^(1+(j-1)) B_(1 j) det C_j]$, and the bracket is
  exactly the first-row expansion of $tilde(B)_(i k)$.
]

#thm[4.4 — Cofactor expansion along any row][
  $forall A in M_(n times n) (F)$, $forall i in {1, dots, n}$:
  $ det(A) = sum_(j=1)^n (-1)^(i+j) A_(i j) det(tilde(A)_(i j)). $
]
#proof[
  $i = 1$ is the definition. Otherwise write row $i$ as $sum_j A_(i j) e_j$ and use linearity in row $i$ (4.3):
  $det(A) = sum_j A_(i j) det(B_j)$, where $B_j$ is $A$ with row $i$ replaced by $e_j$. By the Lemma,
  $det(B_j) = (-1)^(i+j) det((tilde(B_j))_(i j)) = (-1)^(i+j) det(tilde(A)_(i j))$.
]

#cor[4.4 Cor. — Two identical rows][
  If $A in M_(n times n) (F)$ has two identical rows, then $det(A) = 0$.
]
#proof[
  Induction on $n$; $n = 2$ is direct. For $n >= 3$ with rows $r, s$ equal, expand along a row $i in.not {r, s}$ (4.4):
  each $tilde(A)_(i j)$ has two identical rows, so has determinant $0$.
]

#thm[4.5 — Swapping two rows][
  If $B$ is obtained from $A in M_(n times n) (F)$ by interchanging two rows, then $det(B) = -det(A)$.
]
#proof[
  Say rows $r < s$ of $A$ are $u, v$. The matrix with $u + v$ in both rows $r$ and $s$ has determinant $0$ (Cor. to 4.4).
  Expanding by linearity in rows $r$ and $s$:
  $0 = det(dots, u, dots, u, dots) + det(dots, u, dots, v, dots) + det(dots, v, dots, u, dots) + det(dots, v, dots, v, dots)
  = 0 + det(A) + det(B) + 0$.
]

#thm[4.6 — Adding a multiple of a row][
  If $B$ is obtained from $A in M_(n times n) (F)$ by adding a multiple of one row to another row, then $det(B) = det(A)$.
]
#proof[
  Row $s$ of $B$ is $a_s + k a_r$ ($r != s$). By 4.3, $det(B) = det(A) + k det(C)$, where $C$ is $A$ with row $s$ replaced by
  $a_r$; $C$ has two identical rows, so $det(C) = 0$.
]

#cor[4.6 Cor. — Rank deficiency][
  $A in M_(n times n) (F)$ with $rank(A) < n$ $=> det(A) = 0$.
]
#proof[
  The rows are dependent (Cor. 2 to 3.6), so some row $a_r = sum_(i != r) c_i a_i$. Subtracting $c_i a_i$ from row $r$ for each
  $i$ (type 3, determinant unchanged by 4.6) gives a zero row, so $det(A) = 0$ (Cor. to 4.3).
]

#prop[§4.2 — Effect of elementary row operations][
  If $B$ is obtained from $A in M_(n times n) (F)$ by
  + a type 1 operation (swap): $det(B) = -det(A)$;
  + a type 2 operation (multiply a row by $k != 0$): $det(B) = k det(A)$;
  + a type 3 operation (add a multiple of a row): $det(B) = det(A)$.
  Hence for elementary matrices: $det(E) = -1$, $k$, $1$ for types 1, 2, 3 respectively, and $det(E A) = det(E) det(A)$.
]

#prop[§4.2 — Triangular matrices][
  The determinant of an upper (or lower) triangular matrix is the product of its diagonal entries.
]
#proof[
  Induction on $n$: for upper triangular $A$, expand along row $n$ (4.4), whose only possibly nonzero entry is $A_(n n)$:
  $det(A) = A_(n n) det(tilde(A)_(n n))$ with $tilde(A)_(n n)$ upper triangular. (Lower triangular: expand along row 1.)
]

== 4.3 Properties of Determinants

#thm[4.7 — Multiplicativity][
  $forall A, B in M_(n times n) (F)$: $det(A B) = det(A) dot det(B)$.
]
#proof[
  For $A$ elementary this is the Prop. in §4.2 (left-multiplying by $E$ performs the row operation).
  If $rank(A) < n$: $rank(A B) <= rank(A) < n$ (3.7), so both sides are $0$ (Cor. to 4.6).
  If $rank(A) = n$: $A = E_m dots.c E_1$ (Cor. 3 to 3.6), so
  $det(A B) = det(E_m) dots.c det(E_1) det(B)$; taking $B = I$ shows $det(A) = det(E_m) dots.c det(E_1)$.
]

#cor[4.7 Cor. — Invertible ⟺ $det != 0$][
  $A in M_(n times n) (F)$ is invertible $<=> det(A) != 0$. If $A$ is invertible, $det(A^(-1)) = 1 \/ det(A)$.
]
#proof[
  Not invertible $=> rank(A) < n => det(A) = 0$. Invertible $=> 1 = det(I) = det(A A^(-1)) = det(A) det(A^(-1))$.
]

#thm[4.8 — Transpose][
  $forall A in M_(n times n) (F)$: $det(A^t) = det(A)$.
]
#proof[
  If $A$ is not invertible, $rank(A^t) = rank(A) < n$, so both are $0$. Otherwise $A = E_m dots.c E_1$, so
  $A^t = E_1^t dots.c E_m^t$. For elementary $E$, $E^t$ is elementary of the same type with $det(E^t) = det(E)$
  (types 1, 2 are symmetric; a type 3 transposes to a type 3). Apply 4.7.
]

#prop[§4.3 — Column versions][
  By Thm 4.8, everything about rows holds for columns: $det$ is linear in each column; column swaps negate; adding a
  multiple of a column preserves $det$; and cofactor expansion works along any column:
  $det(A) = sum_(i=1)^n (-1)^(i+j) A_(i j) det(tilde(A)_(i j))$ for each fixed $j$.
]

#thm[4.9 — Cramer's Rule][
  Let $A x = b$ be a system of $n$ equations in $n$ unknowns with $det(A) != 0$. Then the unique solution
  $x = (x_1, dots, x_n)^t$ is given by
  $ x_k = det(M_k) / det(A), quad k = 1, dots, n, $
  where $M_k$ is $A$ with column $k$ replaced by $b$.
]
#proof[
  $det(A) != 0 =>$ $A$ invertible $=>$ unique solution $x$ (3.10). Let $X_k$ be $I_n$ with column $k$ replaced by $x$.
  Then $A X_k = M_k$ (column $j != k$ is $A e_j = a_j$; column $k$ is $A x = b$). Expanding along row $k$, $det(X_k) = x_k$.
  So $det(M_k) = det(A) det(X_k) = det(A) x_k$.
]

#prop[§4.3 — Geometric meaning][
  For $A in M_(n times n) (RR)$ with rows $a_1, dots, a_n$: $abs(det(A))$ is the $n$-dimensional volume of the parallelepiped
  with edges $a_1, dots, a_n$; when the rows are independent, the sign of $det(A)$ is the orientation of ${a_1, dots, a_n}$.
]

#def[Classical adjoint (§4.3 exercises)][
  The _classical adjoint_ of $A in M_(n times n) (F)$ is $C^t$, where $C_(i j) = c_(i j)$ is the $(i, j)$-cofactor of $A$.
  Then $A C^t = C^t A = det(A) I_n$; so if $det(A) != 0$, $A^(-1) = det(A)^(-1) C^t$.
  (Not the same thing as the adjoint $A^*$ of §6.1.)
]

#prop[§4.3 — Further facts (exercises)][
  For $A, B in M_(n times n) (F)$, $c in F$:
  + $det(c A) = c^n det(A)$.
  + If $B = Q^(-1) A Q$ (similar), then $det(B) = det(A)$.
  + Block triangular: $det mat(A, B; O, C) = det(A) det(C)$ for square blocks $A, C$.
]
#proof[
  (a) Scale each of the $n$ rows (4.3). (b) $det(Q^(-1)) det(A) det(Q) = det(A)$ by 4.7 and its Cor.
  (c) Induction, expanding along the first column.
]

#def[Determinant of a linear operator][
  For a linear operator $T$ on finite-dimensional $V$: #notation($det(T)$, meaning: [Determinant of an operator]) $:= det([T]_beta)$ for any ordered basis $beta$.
  Well-defined since matrices of $T$ in different bases are similar (2.23) and similar matrices have equal determinants.
]

== 4.4 Summary — Important Facts about Determinants

#prop[§4.4 — Properties of the determinant][
  For $A, B in M_(n times n) (F)$:
  + $n = 1$: $det(A) = A_(11)$. $n = 2$: $det mat(a, b; c, d) = a d - b c$.
  + Cofactor expansion along any row $i$ or column $j$:
    $det(A) = sum_j (-1)^(i+j) A_(i j) det(tilde(A)_(i j)) = sum_i (-1)^(i+j) A_(i j) det(tilde(A)_(i j))$.
  + Row (or column) operations: swap $=> times (-1)$; scale a row by $k$ $=> times k$; add a multiple of a row $=> $ unchanged.
  + Triangular $=>$ $det$ = product of diagonal entries; $det(I) = 1$.
  + Two identical rows (columns), or a zero row (column) $=> det = 0$.
  + $det(A B) = det(A) det(B)$.
  + $A$ invertible $<=> det(A) != 0$; then $det(A^(-1)) = det(A)^(-1)$.
  + $det(A^t) = det(A)$.
  + Similar matrices have the same determinant.
]

#definitions-index()
