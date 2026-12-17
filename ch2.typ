#import "notes.typ": *
#import "functions.typ": *

= 2 Linear Transformations and Matrices

== 2.1 Linear Transformations, Null Spaces, and Ranges

#def[Linear transformation][
  Let $V, W$ be vector spaces over $F$. $T: V -> W$ is _linear_ if $forall x, y in V$, $forall c in F$:
  + $T(x + y) = T(x) + T(y)$
  + $T(c x) = c T(x)$
]

#prop[§2.1 — Basic properties of linear maps][
  Let $T: V -> W$.
  + $T$ linear $=> T(0) = 0$.
  + $T$ linear $<=> T(c x + y) = c T(x) + T(y)$ $forall x, y in V, c in F$.
  + $T$ linear $=> T(x - y) = T(x) - T(y)$.
  + $T$ linear $<=> T(sum_(i=1)^n a_i x_i) = sum_(i=1)^n a_i T(x_i)$ $forall x_i in V, a_i in F$.
]
#proof[
  (a) $T(0) = T(0 dot 0) = 0 dot T(0) = 0$.
  (b) ($=>$) clear. ($<==$) $c = 1$ gives additivity; then $T(0) = T(0 + 0) = 2T(0) => T(0) = 0$, and $y = 0$ gives
  $T(c x) = c T(x)$.
  (c) $T(x - y) = T(x + (-1)y) = T(x) - T(y)$.
  (d) Induction on $n$ using (b).
]

#def[Identity and zero transformations][
  #notation($I_V$, meaning: [Identity map on $V$]): $V -> V$, $I_V (x) = x$. #notation($T_0$, meaning: [Zero transformation]): $V -> W$, $T_0 (x) = 0$. Both are linear.
  Write $I$ for $I_V$ when $V$ is clear.
]

#def[Null space, range][
  For linear $T: V -> W$:
  #notation($N(T)$, meaning: [Null space (kernel) of $T$]) $= {x in V : T(x) = 0}$ (_null space_ / kernel),
  #notation($R(T)$, meaning: [Range (image) of $T$]) $= {T(x) : x in V}$ (_range_ / image).
]

#thm[2.1 — $N(T)$, $R(T)$ are subspaces][
  $T: V -> W$ linear $=>$ $N(T)$ is a subspace of $V$ and $R(T)$ is a subspace of $W$.
]
#proof[
  $T(0) = 0 => 0 in N(T), 0 in R(T)$. $x, y in N(T) => T(x + y) = 0 + 0 = 0$, $T(c x) = c 0 = 0$.
  $T(x) + T(y) = T(x + y) in R(T)$, $c T(x) = T(c x) in R(T)$. Apply Thm 1.3.
]

#thm[2.2 — Range is spanned by the image of a basis][
  $T: V -> W$ linear, $beta = {v_1, dots, v_n}$ a basis for $V$ $=>$
  $R(T) = span(T(beta)) = span{T(v_1), dots, T(v_n)}$. (Also true for infinite $beta$.)
]
#proof[
  $T(v_i) in R(T)$ and $R(T)$ is a subspace, so $span(T(beta)) subset.eq R(T)$ (Thm 1.5).
  If $w = T(v)$, write $v = sum a_i v_i$; then $w = sum a_i T(v_i) in span(T(beta))$.
]

#def[Nullity, rank][
  If $N(T)$, $R(T)$ are finite-dimensional: #notation($nullity(T)$, meaning: [$dim N(T)$]) $= dim N(T)$, #notation($rank(T)$, meaning: [$dim R(T)$]) $= dim R(T)$.
]

#thm[2.3 — Dimension Theorem (rank–nullity)][
  $T: V -> W$ linear, $V$ finite-dimensional $=> nullity(T) + rank(T) = dim(V)$.
]
#proof[
  Let $dim V = n$, $dim N(T) = k$, ${v_1, dots, v_k}$ a basis of $N(T)$, extended to a basis ${v_1, dots, v_n}$ of $V$
  (Cor. to 1.11). Claim $S = {T(v_(k+1)), dots, T(v_n)}$ is a basis for $R(T)$ with $n - k$ distinct elements.
  Spans: by Thm 2.2, $R(T) = span{T(v_1), dots, T(v_n)} = span(S)$ since $T(v_i) = 0$ for $i <= k$.
  Independent: $sum_(i > k) b_i T(v_i) = 0 => T(sum_(i>k) b_i v_i) = 0 => sum_(i>k) b_i v_i in N(T)$, so
  $sum_(i>k) b_i v_i = sum_(i<=k) c_i v_i$; independence of ${v_1, dots, v_n}$ forces all $b_i = 0$.
  (The same argument shows the $T(v_i)$, $i > k$, are distinct.) So $rank(T) = n - k$.
]

#thm[2.4 — One-to-one iff trivial kernel][
  $T: V -> W$ linear. $T$ is one-to-one $<=> N(T) = {0}$.
]
#proof[
  ($=>$) $T(x) = 0 = T(0) => x = 0$. ($<==$) $T(x) = T(y) => T(x - y) = 0 => x - y = 0$.
]

#thm[2.5 — One-to-one ⟺ onto (equal finite dimension)][
  $V, W$ finite-dimensional with $dim(V) = dim(W)$, $T: V -> W$ linear. TFAE:
  + $T$ is one-to-one.
  + $T$ is onto.
  + $rank(T) = dim(V)$.
]
#proof[
  $T$ 1-1 $<=> N(T) = {0}$ (2.4) $<=> nullity(T) = 0 <=> rank(T) = dim V$ (2.3) $<=> rank(T) = dim W
  <=> R(T) = W$ (Thm 1.11) $<=> T$ onto.
]

#prop[§2.1 — Remark][
  Thm 2.5 fails if $V$ is infinite-dimensional (e.g. a map on $P(F)$ can be onto but not 1-1, or vice versa).
]

#thm[2.6 — Linear maps are determined freely on a basis][
  Let ${v_1, dots, v_n}$ be a basis for $V$ and $w_1, dots, w_n in W$ arbitrary. Then $exists!$ linear $T: V -> W$ with
  $T(v_i) = w_i$ for $i = 1, dots, n$.
]
#proof[
  Each $x in V$ is uniquely $x = sum a_i v_i$ (Thm 1.8); define $T(x) = sum a_i w_i$.
  Linear: if $x = sum a_i v_i$, $y = sum b_i v_i$, then $c x + y = sum (c a_i + b_i) v_i$, so
  $T(c x + y) = sum (c a_i + b_i) w_i = c T(x) + T(y)$. Clearly $T(v_i) = w_i$.
  Unique: if $U$ is linear with $U(v_i) = w_i$, then $U(x) = sum a_i U(v_i) = sum a_i w_i = T(x)$.
]

#cor[2.6 Cor. — Agreement on a basis][
  $V$ with finite basis ${v_1, dots, v_n}$; $U, T: V -> W$ linear with $U(v_i) = T(v_i)$ $forall i$ $=> U = T$.
]

#def[Projection (§2.1 exercises)][
  Suppose $V = W_1 plus.o W_2$. $T: V -> V$ is the _projection on $W_1$ along $W_2$_ if $T(x) = x_1$ whenever
  $x = x_1 + x_2$ with $x_1 in W_1$, $x_2 in W_2$. Then $T$ is linear, $R(T) = W_1$, $N(T) = W_2$.
]

#def[$T$-invariant subspace, restriction (§2.1 exercises)][
  $T: V -> V$ linear. A subspace $W$ is _$T$-invariant_ if $T(W) subset.eq W$ ($T(x) in W$ $forall x in W$).
  Then the _restriction_ #notation($T_W$, meaning: [Restriction of $T$ to invariant $W$]): $W -> W$, $T_W (x) = T(x)$, is linear. (See §5.4.)
]

== 2.2 The Matrix Representation of a Linear Transformation

#def[Ordered basis][
  An _ordered basis_ for finite-dimensional $V$ is a basis endowed with a specific order (a finite sequence of
  linearly independent vectors generating $V$).
  _Standard ordered bases_: ${e_1, dots, e_n}$ for $F^n$; ${1, x, dots, x^n}$ for $P_n (F)$.
]

#def[Coordinate vector][
  Let $beta = {u_1, dots, u_n}$ be an ordered basis for $V$, $x in V$, and $x = sum a_i u_i$ (unique by Thm 1.8).
  The _coordinate vector of $x$ relative to $beta$_ is #notation($[x]_beta$, meaning: [Coordinates of $x$ in basis $beta$]) $= (a_1, dots, a_n)^t in F^n$.
  Note $[u_i]_beta = e_i$; the map $x |-> [x]_beta$ is linear (Thm 2.21).
]

#def[Matrix representation $[T]_beta^gamma$][
  Let $T: V -> W$ be linear, $beta = {v_1, dots, v_n}$ and $gamma = {w_1, dots, w_m}$ ordered bases. Write
  $T(v_j) = sum_(i=1)^m a_(i j) w_i$ ($1 <= j <= n$; the $a_(i j)$ are unique). The $m times n$ matrix $A = (a_(i j))$ is the
  _matrix representing $T$ in the ordered bases $beta$ and $gamma$_: #notation($[T]_beta^gamma$, meaning: [Matrix of $T$ in bases $beta$, $gamma$]) $= A$.
  If $V = W$ and $beta = gamma$, write #notation($[T]_beta$, meaning: [Matrix of $T$ in basis $beta$]).
  *Key fact:* column $j$ of $[T]_beta^gamma$ is $[T(v_j)]_gamma$. By Cor. to 2.6, $[U]_beta^gamma = [T]_beta^gamma => U = T$.
]

#def[Sum and scalar multiple of maps][
  For functions $T, U: V -> W$ and $a in F$: $(T + U)(x) = T(x) + U(x)$, $(a T)(x) = a T(x)$.
]

#thm[2.7 — Linear maps form a vector space][
  $T, U: V -> W$ linear.
  + $forall a in F$, $a T + U$ is linear.
  + With these operations, the set of all linear maps $V -> W$ is a vector space over $F$.
]
#proof[
  (a) $(a T + U)(c x + y) = a(c T(x) + T(y)) + c U(x) + U(y) = c (a T + U)(x) + (a T + U)(y)$.
  (b) Zero vector is $T_0$; each axiom holds pointwise because it holds in $W$.
]

#def[$Lin(V, W)$][
  #notation($Lin(V, W)$, meaning: [Linear maps $V -> W$]) $=$ the vector space of all linear transformations $V -> W$. #notation($Lin(V)$, meaning: [Linear operators on $V$]) $= Lin(V, V)$.
]

#thm[2.8 — Representation respects $+$ and scaling][
  $V, W$ finite-dimensional with ordered bases $beta, gamma$; $T, U: V -> W$ linear. Then
  + $[T + U]_beta^gamma = [T]_beta^gamma + [U]_beta^gamma$
  + $[a T]_beta^gamma = a [T]_beta^gamma$ $forall a in F$
]
#proof[
  If $T(v_j) = sum_i a_(i j) w_i$ and $U(v_j) = sum_i b_(i j) w_i$, then $(T + U)(v_j) = sum_i (a_(i j) + b_(i j)) w_i$ and
  $(a T)(v_j) = sum_i a a_(i j) w_i$. Read off entries.
]

#def[Kronecker delta, identity matrix][
  #notation($delta_(i j)$, meaning: [Kronecker delta]) $= 1$ if $i = j$, $0$ if $i != j$. The $n times n$ _identity matrix_ #notation($I_n$, meaning: [$n times n$ identity matrix]) has
  $(I_n)_(i j) = delta_(i j)$.
]

== 2.3 Composition of Linear Transformations and Matrix Multiplication

#thm[2.9 — Composition is linear][
  $T: V -> W$, $U: W -> Z$ linear $=>$ $U T := U compose T: V -> Z$ is linear.
]
#proof[$U T(a x + y) = U(a T(x) + T(y)) = a U T(x) + U T(y)$.]

#thm[2.10 — Algebra of composition][
  $T, U_1, U_2 in Lin(V)$. Then
  + $T(U_1 + U_2) = T U_1 + T U_2$ and $(U_1 + U_2) T = U_1 T + U_2 T$
  + $T(U_1 U_2) = (T U_1) U_2$
  + $T I = I T = T$
  + $a(U_1 U_2) = (a U_1) U_2 = U_1 (a U_2)$ $forall a in F$
  (Analogous statements hold for maps between different spaces.)
]
#proof[
  Evaluate at $x$. (a) $T(U_1 x + U_2 x) = T U_1 x + T U_2 x$ by linearity of $T$; the second is the definition of $+$.
  (b) Composition of functions is associative. (c) Trivial. (d) $U_1(a U_2 x) = a U_1 U_2 x$ by linearity of $U_1$.
]

#def[Matrix product][
  $A in M_(m times n) (F)$, $B in M_(n times p) (F)$. The _product_ $A B in M_(m times p) (F)$ has
  $ (A B)_(i j) = sum_(k=1)^n A_(i k) B_(k j), quad 1 <= i <= m, 1 <= j <= p. $
  Motivation: if $A = [U]_beta^gamma$, $B = [T]_alpha^beta$, then $(U T)(v_j) = sum_i (sum_k A_(i k) B_(k j)) z_i$.
  Facts: $(A B)^t = B^t A^t$; in general $A B != B A$.
]

#thm[2.11 — Matrix of a composition][
  $V, W, Z$ finite-dimensional with ordered bases $alpha, beta, gamma$; $T: V -> W$, $U: W -> Z$ linear. Then
  $ [U T]_alpha^gamma = [U]_beta^gamma [T]_alpha^beta. $
]
#proof[
  Let $alpha = {v_j}$, $beta = {w_k}$, $gamma = {z_i}$, $A = [U]_beta^gamma$, $B = [T]_alpha^beta$. Then
  $(U T)(v_j) = U(sum_k B_(k j) w_k) = sum_k B_(k j) sum_i A_(i k) z_i = sum_i (A B)_(i j) z_i$.
]

#cor[2.11 Cor. — Operators][
  $V$ finite-dimensional with ordered basis $beta$, $T, U in Lin(V)$ $=> [U T]_beta = [U]_beta [T]_beta$.
]

#thm[2.12 — Algebra of matrix multiplication][
  $A in M_(m times n) (F)$, $B, C in M_(n times p) (F)$, $D, E in M_(q times m) (F)$. Then
  + $A(B + C) = A B + A C$ and $(D + E) A = D A + E A$
  + $a(A B) = (a A) B = A(a B)$ $forall a in F$
  + $I_m A = A = A I_n$
  + If $dim V = n$ and $beta$ is an ordered basis for $V$, then $[I_V]_beta = I_n$.
]
#proof[
  (a) $(A(B + C))_(i j) = sum_k A_(i k)(B_(k j) + C_(k j)) = (A B)_(i j) + (A C)_(i j)$; similarly on the right.
  (b) Same style. (c) $(I_m A)_(i j) = sum_k delta_(i k) A_(k j) = A_(i j)$. (d) $I_V (v_j) = v_j = sum_i delta_(i j) v_i$.
]

#cor[2.12 Cor. — Linearity of products][
  $A in M_(m times n) (F)$, $B_1, dots, B_k in M_(n times p) (F)$, $C_1, dots, C_k in M_(q times m) (F)$, $a_i in F$:
  $A(sum a_i B_i) = sum a_i A B_i$ and $(sum a_i C_i) A = sum a_i C_i A$.
]

#def[Powers of a square matrix][
  For $A in M_(n times n) (F)$: $A^1 = A$, $A^k = A^(k-1) A$ ($k >= 2$), $A^0 = I_n$.
  (No cancellation: $A^2 = O$ is possible with $A != O$.)
]

#thm[2.13 — Columns of a product][
  $A in M_(m times n) (F)$, $B in M_(n times p) (F)$; $u_j, v_j$ the $j$-th columns of $A B$, $B$. Then
  + $u_j = A v_j$
  + $v_j = B e_j$
]
#proof[
  (a) The $i$-th entry of $u_j$ is $(A B)_(i j) = sum_k A_(i k) B_(k j)$, which is the $i$-th entry of $A v_j$.
  (b) $(B e_j)_i = sum_k B_(i k) delta_(k j) = B_(i j)$.
]

#prop[§2.3 — Rows and columns of products][
  Column $j$ of $A B$ is a linear combination of the columns of $A$ with coefficients from column $j$ of $B$.
  Row $i$ of $A B$ is (row $i$ of $A$)$B$, a combination of the rows of $B$.
]

#thm[2.14 — Coordinates of $T(u)$][
  $V, W$ finite-dimensional with ordered bases $beta, gamma$; $T: V -> W$ linear. Then $forall u in V$:
  $ [T(u)]_gamma = [T]_beta^gamma [u]_beta. $
]
#proof[
  Let $beta = {v_j}$, $gamma = {w_i}$, $A = [T]_beta^gamma$, $u = sum_j a_j v_j$. Then
  $T(u) = sum_j a_j sum_i A_(i j) w_i = sum_i (sum_j A_(i j) a_j) w_i$, and $sum_j A_(i j) a_j = (A [u]_beta)_i$.
]

#def[Left-multiplication transformation $L_A$][
  For $A in M_(m times n) (F)$: #notation($L_A$, meaning: [Left multiplication $x |-> A x$]): $F^n -> F^m$, $L_A (x) = A x$.
]

#thm[2.15 — Properties of $L_A$][
  $A in M_(m times n) (F)$. Then $L_A$ is linear. If also $B in M_(m times n) (F)$ and $beta, gamma$ are the standard ordered
  bases of $F^n, F^m$:
  + $[L_A]_beta^gamma = A$
  + $L_A = L_B <=> A = B$
  + $L_(A + B) = L_A + L_B$ and $L_(a A) = a L_A$ $forall a in F$
  + If $T: F^n -> F^m$ is linear, $exists!$ $C in M_(m times n) (F)$ with $T = L_C$; in fact $C = [T]_beta^gamma$.
  + If $E in M_(n times p) (F)$, then $L_(A E) = L_A L_E$.
  + If $m = n$, then $L_(I_n) = I_(F^n)$.
]
#proof[
  Linearity from Thm 2.12. (a) Column $j$ of $[L_A]_beta^gamma$ is $L_A (e_j) = A e_j =$ column $j$ of $A$ (2.13(b)).
  (b) $A = [L_A]_beta^gamma = [L_B]_beta^gamma = B$. (c) Entrywise / Thm 2.8.
  (d) With $C = [T]_beta^gamma$: $T(x) = [T(x)]_gamma = C [x]_beta = C x$ (2.14; coordinates in standard bases are the vectors
  themselves). Uniqueness by (b).
  (e) $(A E) e_j = A (E e_j)$ (2.13), so $L_(A E)$ and $L_A L_E$ agree on a basis; Cor. to 2.6.
  (f) Trivial.
]

#thm[2.16 — Associativity][
  $A(B C) = (A B) C$ whenever the products are defined.
]
#proof[
  $L_(A(B C)) = L_A L_(B C) = L_A (L_B L_C) = (L_A L_B) L_C = L_(A B) L_C = L_((A B) C)$ by 2.15(e) and associativity of
  composition; then 2.15(b).
]

== 2.4 Invertibility and Isomorphisms

#def[Inverse of a linear map][
  $T: V -> W$ linear. $U: W -> V$ is an _inverse_ of $T$ if $T U = I_W$ and $U T = I_V$. $T$ is _invertible_ if it has
  an inverse; the inverse is unique, denoted #notation($T^(-1)$, meaning: [Inverse of a linear map]).
]

#prop[§2.4 — Facts on inverses][
  For invertible $T, U$:
  + $(T U)^(-1) = U^(-1) T^(-1)$.
  + $T^(-1)$ is invertible and $(T^(-1))^(-1) = T$.
  + A function is invertible iff it is one-to-one and onto. Hence, for $T: V -> W$ linear with $dim V = dim W < oo$,
    $T$ invertible $<=> rank(T) = dim(V)$ (Thm 2.5).
]

#thm[2.17 — The inverse is linear][
  $T: V -> W$ linear and invertible $=> T^(-1): W -> V$ is linear.
]
#proof[
  Let $y_1, y_2 in W$, $x_i = T^(-1)(y_i)$. Then
  $T^(-1)(c y_1 + y_2) = T^(-1)(T(c x_1 + x_2)) = c x_1 + x_2 = c T^(-1)(y_1) + T^(-1)(y_2)$.
]

#cor[2.17 Cor. — Invertible maps preserve dimension][
  $T: V -> W$ invertible linear. Then $V$ is finite-dimensional $<=>$ $W$ is; in that case $dim(V) = dim(W)$.
]
#proof[
  If $V$ has a finite basis $beta$, then $W = R(T) = span(T(beta))$ (2.2) is finite-dimensional (1.9). Conversely apply this
  to $T^(-1)$. Then $T$ is 1-1 and onto, so $nullity(T) = 0$ and $rank(T) = dim W$; Thm 2.3 gives $dim V = dim W$.
]

#def[Invertible matrix][
  $A in M_(n times n) (F)$ is _invertible_ if $exists B in M_(n times n) (F)$ with $A B = B A = I$. Such $B$ is unique
  ($C = C I = C(A B) = (C A) B = B$) and is denoted #notation($A^(-1)$, meaning: [Inverse of a matrix]).
]

#thm[2.18 — $T$ invertible ⟺ $[T]_beta^gamma$ invertible][
  $V, W$ finite-dimensional with ordered bases $beta, gamma$; $T: V -> W$ linear. Then $T$ is invertible $<=>$
  $[T]_beta^gamma$ is invertible. Moreover $[T^(-1)]_gamma^beta = ([T]_beta^gamma)^(-1)$.
]
#proof[
  ($=>$) $dim V = dim W = n$ by Cor. to 2.17, so $[T]_beta^gamma$ is $n times n$.
  $I_n = [I_V]_beta = [T^(-1) T]_beta = [T^(-1)]_gamma^beta [T]_beta^gamma$ and similarly
  $[T]_beta^gamma [T^(-1)]_gamma^beta = [I_W]_gamma = I_n$.
  ($<==$) Let $A = [T]_beta^gamma$ have inverse $B$ (so $dim V = dim W = n$). By Thm 2.6 $exists$ linear $U: W -> V$ with
  $U(w_j) = sum_i B_(i j) v_i$, i.e. $[U]_gamma^beta = B$. Then $[U T]_beta = B A = I_n = [I_V]_beta$, so $U T = I_V$;
  likewise $T U = I_W$.
]

#cor[2.18 Cor. 1 — Operators][
  $V$ finite-dimensional with ordered basis $beta$, $T in Lin(V)$. $T$ invertible $<=> [T]_beta$ invertible, and
  $[T^(-1)]_beta = ([T]_beta)^(-1)$.
]

#cor[2.18 Cor. 2 — Matrices][
  $A in M_(n times n) (F)$. $A$ invertible $<=> L_A$ invertible, and $(L_A)^(-1) = L_(A^(-1))$.
]

#def[Isomorphism][
  $V$ is _isomorphic_ to $W$, #notation($V tilde.equiv W$, meaning: [$V$ is isomorphic to $W$]), if $exists$ an invertible linear $T: V -> W$; such $T$ is an
  _isomorphism_ from $V$ onto $W$. ("Is isomorphic to" is an equivalence relation.)
]

#thm[2.19 — Isomorphic ⟺ same dimension][
  $V, W$ finite-dimensional over $F$. $V tilde.equiv W <=> dim(V) = dim(W)$.
]
#proof[
  ($=>$) Cor. to 2.17. ($<==$) Take bases ${v_1, dots, v_n}$, ${w_1, dots, w_n}$ and $T$ linear with $T(v_i) = w_i$
  (2.6). $R(T) = span{w_i} = W$, so $T$ is onto, hence 1-1 by Thm 2.5, hence an isomorphism.
]

#cor[2.19 Cor. — $V tilde.equiv F^n$][
  $V$ over $F$: $V tilde.equiv F^n <=> dim(V) = n$.
]

#thm[2.20 — $Lin(V, W) tilde.equiv M_(m times n) (F)$][
  $dim V = n$, $dim W = m$, with ordered bases $beta, gamma$. Then $Phi_beta^gamma: Lin(V, W) -> M_(m times n) (F)$,
  $Phi_beta^gamma (T) = [T]_beta^gamma$, is an isomorphism.
]
#proof[
  Linear by Thm 2.8. Bijective: for each $A in M_(m times n) (F)$, Thm 2.6 gives a unique linear $T$ with
  $T(v_j) = sum_i A_(i j) w_i$ $forall j$, i.e. a unique $T$ with $[T]_beta^gamma = A$.
]

#cor[2.20 Cor. — Dimension of $Lin(V, W)$][
  $dim V = n$, $dim W = m$ $=> dim Lin(V, W) = m n$.
]

#def[Standard representation $phi_beta$][
  For an ordered basis $beta$ of an $n$-dimensional $V$ over $F$: #notation($phi_beta$, meaning: [Standard representation $x |-> [x]_beta$]): $V -> F^n$, $phi_beta (x) = [x]_beta$.
]

#thm[2.21 — $phi_beta$ is an isomorphism][
  For any finite-dimensional $V$ with ordered basis $beta$, $phi_beta$ is an isomorphism.
]
#proof[
  Linear: $x = sum a_i v_i$, $y = sum b_i v_i => [c x + y]_beta = c [x]_beta + [y]_beta$.
  1-1: $[x]_beta = 0 => x = 0$. Same dimension $=>$ onto (Thm 2.5).
]

#prop[§2.4 — Commutative diagram][
  For $T: V -> W$ with $A = [T]_beta^gamma$: $phi_gamma compose T = L_A compose phi_beta$ (this is Thm 2.14).
  So $T$ can be studied via $L_A$, transported by the isomorphisms $phi_beta, phi_gamma$.
]

== 2.5 The Change of Coordinate Matrix

#thm[2.22 — Change of coordinates][
  $beta, beta'$ ordered bases for finite-dimensional $V$, $Q = [I_V]_(beta')^beta$. Then
  + $Q$ is invertible.
  + $forall v in V$: $[v]_beta = Q [v]_(beta')$.
]
#proof[
  (a) $I_V$ is invertible, so $Q$ is invertible by Thm 2.18.
  (b) $[v]_beta = [I_V (v)]_beta = [I_V]_(beta')^beta [v]_(beta') = Q [v]_(beta')$ by Thm 2.14.
]

#def[Change of coordinate matrix][
  $Q = [I_V]_(beta')^beta$ is the _change of coordinate matrix_; it _changes $beta'$-coordinates into $beta$-coordinates_.
  If $beta' = {x'_1, dots, x'_n}$, column $j$ of $Q$ is $[x'_j]_beta$. $Q^(-1) = [I_V]_beta^(beta')$ changes
  $beta$-coordinates into $beta'$-coordinates.
]

#def[Linear operator][
  A _linear operator_ on $V$ is a linear map $T: V -> V$.
]

#thm[2.23 — Change of basis for an operator][
  $T$ a linear operator on finite-dimensional $V$; $beta, beta'$ ordered bases; $Q$ the change of coordinate matrix from
  $beta'$- to $beta$-coordinates. Then
  $ [T]_(beta') = Q^(-1) [T]_beta Q. $
]
#proof[
  $I T = T = T I$, so by Thm 2.11:
  $Q [T]_(beta') = [I]_(beta')^beta [T]_(beta')^(beta') = [I T]_(beta')^beta = [T I]_(beta')^beta
  = [T]_beta^beta [I]_(beta')^beta = [T]_beta Q$. Multiply on the left by $Q^(-1)$.
]

#cor[2.23 Cor. — Matrix version][
  $A in M_(n times n) (F)$, $gamma$ an ordered basis for $F^n$. Then $[L_A]_gamma = Q^(-1) A Q$, where $Q$ is the
  $n times n$ matrix whose $j$-th column is the $j$-th vector of $gamma$.
]

#def[Similar matrices][
  $A, B in M_(n times n) (F)$. $B$ is _similar_ to $A$ if $exists$ invertible $Q$ with $B = Q^(-1) A Q$.
  (Similarity is an equivalence relation.) Thm 2.23: matrices of one operator in two bases are similar.
]

#prop[§2.5 — General change of bases (exercise)][
  $T: V -> W$, $beta, beta'$ ordered bases of $V$, $gamma, gamma'$ ordered bases of $W$. With $Q = [I_V]_(beta')^beta$ and
  $P = [I_W]_(gamma')^gamma$: $[T]_(beta')^(gamma') = P^(-1) [T]_beta^gamma Q$.
]

#definitions-index()
