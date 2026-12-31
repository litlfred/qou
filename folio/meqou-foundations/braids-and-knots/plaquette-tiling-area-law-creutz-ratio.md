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

> **Remark.** The multiplicative recursion $W(T + 1, X) = s(X)\,W(T, X)$ defines the plaquette-sewing law algebraically, and item 4 exhibits two canonical $(0, 1)$-valued weights built from $q > 1$: the inverse quantum-two factor $u = 2 / (q + q^{-1})$ and the resolvent family $u_a = (1 + a P)^{-1}$ ordered inversely by the positive weight $a$. Converting $u$ into a continuum area density requires an external lattice-spacing premise not assumed here.
