Let $R$ be a commutative ring in which $2$ is not a zero divisor, and let $e_0, \dots, e_4$ be the standard basis of the full $(3, 2)$ split module $R^5$ (rank-$3$ coordinates $0, 1, 2$, rank-$2$ coordinates $3, 4$), with $S_5$ acting by $e_i \mapsto e_{g(i)}$. Define the fraction-free coordinate vectors in $R^5$:
$$
  C_2 = e_0 - e_1,
  \quad
  T_2^{L} = e_3 - e_4,
  \quad
  T_2^{R} = e_3 + e_4,
  \quad
  X_3 = -(e_0 + e_1 + e_2),
  \quad
  Y_6 = 3 T_2^{R} + 2 X_3.
$$
Because the coordinates of $T_2^{R}$ and $X_3$ do not sum to zero, they lie outside the trace-zero subspace $V_0$ of [the trace-zero cross-symmetry proposition](#prop:split-bundle-cross-symmetry-single-norm), so the bilinear forms here are defined on all of $R^5$ (and the coordinate values of $T_2^{R}$ and $X_3$ represent directions in the grading space rather than the weights of $\bar{\mathbf{5}}$).

Let $\rho \in \mathrm{GL}_5(R)$ be the signed reflection fixing $e_0, e_1, e_2$ and sending $e_3 \mapsto -e_4$, $e_4 \mapsto -e_3$; it negates $T_2^{R}$ and fixes $C_2$, $T_2^{L}$, and $X_3$. Let $B$ be a symmetric bilinear form on $R^5$ invariant under both $S_3 \times S_2$ and $\rho$.

1. *(Four numbers.)* Writing $p = B(e_0, e_0)$, $r = B(e_0, e_1)$, $s = B(e_3, e_3)$, and $t = B(e_3, e_4)$, one has $B(T_2^{R}, X_3) = 0$ and
$$
  \begin{aligned}
    B(C_2, C_2) &= 2(p - r), & B(T_2^{L}, T_2^{L}) &= 2(s - t), \\
    B(T_2^{R}, T_2^{R}) &= 2(s + t), & B(X_3, X_3) &= 3(p + 2r).
  \end{aligned}
$$
For all $p, r, s, t \in R$ there exists such a form.
2. *(One more symmetry leaves one number.)* Suppose $B$ is also invariant under at least one permutation $g \in S_5$ sending some $c \in \{0, 1, 2\}$ into $\{3, 4\}$. Then $B(x, y) = p \sum_{i=0}^4 x_i y_i$ for all $x, y \in R^5$. Consequently $B(C_2, C_2) = B(T_2^{L}, T_2^{L}) = B(T_2^{R}, T_2^{R})$ and
$$
  2 B(X_3, X_3) = 3 B(T_2^{R}, T_2^{R}),
  \qquad
  B(Y_6, Y_6) = 15 B(T_2^{R}, T_2^{R}).
$$
3. *(Permutations alone do not suffice.)* For all $a, b \in R$, the $S_5$-invariant form $B_{a,b}(x, y) = a \sum_i x_i y_i + b (\sum_i x_i)(\sum_i y_i)$ satisfies $B_{a,b}(T_2^{L}, T_2^{L}) = 2a$, $B_{a,b}(T_2^{R}, T_2^{R}) = 2a + 4b$, and $B_{a,b}(Y_6, Y_6) = 30a$.

> **Scope.** Reading positive real norms via inverse-norm squared couplings ($g^2 \propto 1/B(\cdot, \cdot)$) with $C = C_2/2$, $T_3^L = T_2^L/2$, $T_3^R = T_2^R/2$, $X = X_3/3$, and $Y = Y_6/6 = T_3^R + X$, item 1 leaves the four norms independent while item 2 collapses them to a single parameter $p$ with equal norms on $C$, $T_3^L$, and $T_3^R$, $B(X, X) = \tfrac23 B(T_3^R, T_3^R)$ (so $g_X^2 = \tfrac32 g_R^2$), and $B(Y, Y) = \tfrac53 B(T_3^L, T_3^L)$ (again giving ratio $\tfrac38$). Left--right models \cite{pati-salam1974} ordinarily take $g_L = g_R$ from a discrete parity symmetry \cite{senjanovic-mohapatra1975, mohapatra-senjanovic1980} or from $\mathrm{SO}(10)$ unification \cite{bertolini-diluzio-malinsky2009}; here $S_3 \times S_2$ together with one cross-block permutation generates $S_5$, and adjoining $\rho$ generates all permutations with an even number of sign changes, which is the Weyl group of $D_5$ ($\mathrm{SO}(10)$), a stronger assumption than trace-zero invariance on $V_0$ alone. Item 3 shows that $S_5$ without $\rho$ does not suffice. Because $\rho$ belongs to the Weyl group only where the second rank-$2$ factor is active, the proposition does not show that such an intermediate stage exists, and it does not fix the scale at which it begins.
