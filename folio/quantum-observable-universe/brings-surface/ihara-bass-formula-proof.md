The idea is to split the non-backtracking operator into "go forward, then sum over all continuations" minus "turn back", and to move the forward-and-sum part from the edges to the vertices, where it becomes $A$ and $D$.

*Splitting $B$.* Write $S \colon R^E \to R^V$ for $(Sx)(v) = \sum_{s(e) = v} x(e)$, and $P_s, P_t \colon R^V \to R^E$ for the pull-backs $y \mapsto y \circ s$ and $y \mapsto y \circ t$. The sum over all $f$ with $s(f) = t(e)$ is $(P_t S x)(e)$, and the one term excluded from $B$ is $f = \bar e$, which lies in that sum because $s(\bar e) = t(e)$. So $B = P_t S - J$, and $1 - uB = (1 + uJ) - u P_t S$. On the vertex side the same pieces give $A = S P_t$ and $D = S P_s$. Since $t(\bar e) = s(e)$, the reversal turns one pull-back into the other: $J P_t = P_s$. Since $\bar{\bar e} = e$, $J^2 = 1$.

*Clearing $1 + uJ$.* Because $J^2 = 1$, $(1 - uJ)(1 + uJ) = 1 - u^2 = c$. Multiplying $1 - uB$ on the left by $1 - uJ$ therefore gives
$$(1 - uJ)(1 - uB) = c - XY, \qquad X = u(1 - uJ)P_t, \quad Y = S.$$

*Moving to the vertices.* For maps $X \colon R^V \to R^E$ and $Y \colon R^E \to R^V$ and any scalar $c$, the Weinstein–Aronszajn identity says $c^{|V|} \det(c - XY) = c^{|E|} \det(c - YX)$; it is the evaluation at $c$ of the fact that $XY$ and $YX$ have the same characteristic polynomial up to a power of the variable. Here $YX = u(SP_t - u S J P_t) = u(A - uD)$, using $JP_t = P_s$, so $c - YX = c - uA + u^2 D$. Combining with the previous step,
$$c^{|V|} \det(1 - uJ) \det(1 - uB) = c^{|E|} \det(c - uA + u^2 D).$$

*Cancelling.* Taking determinants in $(1 - uJ)(1 + uJ) = c$ gives $\det(1 - uJ)\det(1 + uJ) = c^{|E|}$. Substituting this for $c^{|E|}$ on the right, both sides carry the factor $\det(1 - uJ)$:
$$\det(1 - uJ)\Bigl(c^{|V|}\det(1 - uB) - \det(1 + uJ)\det(c - uA + u^2 D)\Bigr) = 0.$$
If $c$ is a non-zero-divisor then so is $c^{|E|}$, and so is its factor $\det(1 - uJ)$; it can be cancelled, which is (1).

*The free case.* If no edge is its own reversal, the edges split into pairs $\{e, \bar e\}$; choosing one edge from each pair gives a set $O$ with $E = O \sqcup \bar O$, so $|E| = 2|O|$. In the basis adapted to this splitting, $1 + uJ$ is the block operator $\begin{pmatrix} 1 & u \\ u & 1 \end{pmatrix}$, which factors as $\begin{pmatrix} 1 & 0 \\ u & 1 \end{pmatrix}\begin{pmatrix} 1 & u \\ 0 & c \end{pmatrix}$; the first factor has determinant $1$ and the second $c^{|O|}$. So $\det(1 + uJ) = c^{|E|/2}$. In $R[u]$ the element $1 - u^2$ is $-1$ times the monic polynomial $u^2 - 1$, so it is a non-zero-divisor; (1) applies with $u$ the variable, and substituting $\det(1 + uJ) = (1 - u^2)^{|E|/2}$ gives (2). $\square$
