*Write $[n]$ for the quantum integer as a polynomial in $t$, as in [the pion-offset remark](#rem:pion-offset-fusion-rules).*

1. *Let $R$ be a commutative ring and $t, R_q, R_{\bar s}, R_{\bar d} \in R$ with $R_q[4]$ a unit. Then $R_q R_{\bar s}[4] = [3][4]\cdot R_q R_{\bar d}[3]$ if and only if $R_{\bar s} = [3]^2 R_{\bar d}$* (`cable_ratio_iff`).
2. *For every permutation $\pi$ of three points, with $c(\pi)$ the number of its cycles, fixed points included, $2 \le 2^{c(\pi)} \le 8$* (`three_strand_mass_at_one_bounds`).
3. *A weighted sum $\sum_i w_i v_i$ over a finite set, with $w_i \ge 0$, $\sum_i w_i = 1$ and $2 \le v_i \le 8$, lies in $[2, 8]$* (`average_mem_two_eight`).
4. *If $A \le 8$ and $B \ge 2$ in $\mathbb Q$, then $A \neq 12B$* (`average_ratio_ne_twelve`).

Item 1 is the cable reading. Read a meson as a quark piece and an antiquark piece glued along a cable whose interface factor is $[h_X]$, so $R(X) = R_q R_{\bar q}[h_X]$, with $h_\pi = 3$ and $h_K = 4$ and a shared quark piece. Then $R(K) = [3][4]\,R(\pi)$ holds exactly when the strange piece is $[3]^2$ times the down piece. The cable supplies only $[4]/[3]$, and the rest must come from an independent strange input. Items 2 to 4 are the relabelling average. At $q = 1$ the trace mass of a three-strand word is $2^{c}$, with $c$ the number of closure components (`CategoricalMassAtOne.mass_at_one`), so by item 2 it lies in $[2, 8]$. By item 3 an average of such masses with non-negative weights summing to $1$ stays in $[2, 8]$. By item 4 no two such averages are in ratio $12$, the value of $[3][4]$ at $q = 1$.

> **Scope.** The cable chart $R(X) = R_q R_{\bar q}[h_X]$ and the half-sums are a preregistered reading, not a derivation. Item 1 is an equivalence: it gives $[3][4]$ only if $R_{\bar s} = [3]^2 R_{\bar d}$ is supplied from elsewhere. Items 2 to 4 cover averages with non-negative weights only. The measured $m_K^2/m_\pi^2 \approx 12$ is only a comparator.
