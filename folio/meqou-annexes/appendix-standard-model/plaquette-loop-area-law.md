*Let $R$ be a commutative ring and $u \in R$. Define $W(T, X)$ for integers $T, X \ge 0$ by $W(0, X) = 1$ and $W(T + 1, X) = s(X)\,W(T, X)$, where $s(0) = 1$ and $s(X + 1) = u\,s(X)$: each new plaquette sewn along a shared link contributes one factor $u$. For $v, c \in R$ put $D(T, X) = c\,v^{2(T + X)}\,W(T, X)$.*

1. *$W(T, X) = u^{TX}$. In particular $W$ is multiplicative when two rectangles are joined along a side.*
2. *$D(T + 1, X + 1)\,D(T, X) = u\,D(T + 1, X)\,D(T, X + 1)$ for all $T, X, v, c$. For $u = 1$ the difference of the two products is $0$.*
3. *If $R$ is strictly ordered, $0 < u < 1$, $v > 0$ and $c > 0$, then $0 < D(T + 1, X + 1)\,D(T, X) < D(T + 1, X)\,D(T, X + 1)$.*
4. *Let $R$ be strictly ordered and $q > 1$ invertible, and put $P = (q - 1)(1 - q^{-1})$. If $(q + q^{-1})\,u = 2$, then $(q + q^{-1})(1 - u) = P > 0$ and $0 < u < 1$. If $0 < a < b$, $(1 + aP)\,u_a = 1$ and $(1 + bP)\,u_b = 1$, then $0 < u_b < u_a < 1$.*

Item 2 is the ratio of Creutz \cite{creutz1980}, written without division: the perimeter factor $v$ and the corner factor $c$ cancel and the area factor $u$ remains. A loop with only a perimeter law is the case $u = 1$. Item 4 gives two plaquette weights in $(0, 1)$ built from the [aether deformation parameter](#meqou-foundations:def:aether-parameter): $u = 2/[2]_q$, and $u_a = 1/(1 + aP)$ for a positive Casimir weight $a$, where the larger weight gives the smaller $u$.

> **Scope.** The sewing rule, one factor $u$ per plaquette, is the definition of $W$; it is not derived here from an average over link variables. Neither choice of $u$ in item 4 is derived as the plaquette weight of a gauge theory. Turning $u$ into a string tension in physical units needs a lattice spacing. The Lean development names that as a separate premise and gives no instance of it, so nothing here predicts a measured string tension.
