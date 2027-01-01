*Let $R$ be a commutative ring and $u \in R$. Define the strip weight $s(0) = 1$, $s(X + 1) = u\,s(X)$ and the rectangular plaquette expectation $W(0, X) = 1$, $W(T + 1, X) = s(X)\,W(T, X)$ for integers $T, X \ge 0$, and for perimeter and corner factors $v, c \in R$ set $D(T, X) = c\,v^{2(T + X)}\,W(T, X)$. Then:*

1. *$W(T, X) = u^{T X}$, and $W$ is multiplicative across side-by-side concatenation: $W(T + T', X) = W(T, X)\,W(T', X)$ and $W(T, X + X') = W(T, X)\,W(T, X')$.*
2. *For all $u, v, c \in R$ and $T, X \ge 0$, the division-free Creutz identity \cite{creutz1980} holds:*
   $$
     D(T + 1, X + 1)\,D(T, X) \;=\; u\,D(T + 1, X)\,D(T, X + 1),
   $$
   *and at $u = 1$ (pure perimeter scaling) the difference $D(T + 1, X + 1)\,D(T, X) - D(T + 1, X)\,D(T, X + 1)$ vanishes.*
3. *If $R$ is a strictly ordered commutative ring with $0 < u < 1$, $v > 0$, and $c > 0$, then*
   $$
     0 \;<\; D(T + 1, X + 1)\,D(T, X) \;<\; D(T + 1, X)\,D(T, X + 1).
   $$
4. *If $R$ is strictly ordered with $q > 1$ invertible ($q\,q^{-1} = 1$, [aether deformation parameter](#def:aether-parameter)) and $P = (q - 1)(1 - q^{-1})$, then: (a) whenever $(q + q^{-1})\,u = 2$, one has $(q + q^{-1})(1 - u) = P$, $P > 0$, and $0 < u < 1$; and (b) whenever $0 < a < b$ with $(1 + a P)\,u_a = 1$ and $(1 + b P)\,u_b = 1$, one has $0 < u_b < u_a < 1$.*

Item 2 is the ratio of Creutz \cite{creutz1980} written without division: the perimeter factor $v$ and the corner factor $c$ cancel and the area factor $u$ remains. Item 4 gives two plaquette weights in $(0, 1)$ built from [the aether deformation parameter](#def:aether-parameter): $u = 2/(q + q^{-1})$ and $u_a = (1 + a P)^{-1}$ for positive $a$.

> **Scope.** The sewing rule, one factor $u$ per plaquette, is the definition of $W$; it is not derived here from an average over link variables. Neither choice of $u$ in item 4 is derived as the plaquette weight of a gauge theory. Turning $u$ into a string tension in physical units needs a lattice spacing. The Lean development names that as a separate premise and gives no instance of it, so nothing here predicts a measured string tension.
