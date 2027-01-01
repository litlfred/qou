Let $R$ be a commutative ring with invertible unit $q \in R^\times$ ($q\,q^{-1} = 1$), $[2]_q := q + q^{-1}$, and $[3]_q := q^2 + 1 + q^{-2}$, and let $K$ be a strict linearly ordered field:

1. **$\mathfrak{sl}_3$ web valence and $3m$ edge-budget bound.** For the rank-$3$ fundamental module $U$, a trivalent $(0, 3)$-web in the neutral singlet $\mathrm{Inv}_{\mathfrak{sl}_3}(U^{\otimes 3})$ carries $3$ boundary ports (handshaking bound $\lfloor 3m/2 \rfloor \ge 3\lfloor m/2 \rfloor$ across $m$ vertices), whereas an endomorphism $(3, 3)$-web in $\mathrm{End}_{\mathfrak{sl}_3}(U^{\otimes 3})$ carries $6 = 2 \times 3$ boundary ports ($3$ dual strand-pair ports), both obeying the triality congruence $(\text{out} - \text{in}) \equiv 0 \pmod 3$. For every symmetric zero-diagonal matrix $W \in M_m(R)$,
   $$
     \sum_{i=1}^m \sum_{j=1}^m W_{ij} \;=\; 2 \sum_{1 \le i < j \le m} W_{ij}.
   $$
   Over $K$, both the $6$-port vertex budget $\sum_j W_{ij} \le 6$ and the $3$-port-pair sharing cap $\mathrm{cap}(d) := \min(1, 3/d)$ on any non-negative symmetric zero-diagonal adjacency matrix $A_{\mathrm{adj}}$ ($d_i := \sum_k (A_{\mathrm{adj}})_{ik}$, $W^{\mathrm{eff}}_{ij} \le (A_{\mathrm{adj}})_{ij}(\mathrm{cap}(d_i) + \mathrm{cap}(d_j))/2$) enforce
   $$
     \sum_{1 \le i < j \le m} W^{\mathrm{eff}}_{ij} \;\le\; 3m.
   $$
   On the complete graph $K_m$ where each edge consumes $2$ ports per endpoint ($2(m - 1)$ ports per vertex), $m = 4$ achieves exact $6$-port saturation ($2(4 - 1) = 6$), whereas $m = 5$ requires $2(5 - 1) = 8 > 6$ ports.
2. **Elliptic $\mathfrak{sl}_3$ web reductions and $S_3 / S_4$ permutation invariance.** Over $R$, $[2]_q^2 - [3]_q = 1$; with pivotal weights $K_{\mathrm{piv}} = \mathrm{diag}(q^2, 1, q^{-2})$ on $R^3$, every off-diagonal matrix unit $E_{ij}$ ($i \neq j$) satisfies $\mathrm{tr}_q(E_{ij}) = 0$ and $\mathrm{tr}_q(I_3) = [3]_q$, the meridian bigon operator satisfies $U_{\mathrm{mer}}^2 = [2]_q U_{\mathrm{mer}}$, and on $R^3 \otimes R^3$ the meridian cup-cap operator $E_{\mathrm{mer}}$ satisfies $E_{\mathrm{mer}}^2 = [3]_q E_{\mathrm{mer}}$ while double-cap contraction evaluates the elliptic square resolution $I_{\parallel} + E_{\mathrm{mer}}$ to $[3]_q + [3]_q^2 = [2]_q^2[3]_q$ \cite{cautis-kamnitzer-morrison2014}. Every symmetric pairwise web functional and port determinant $\det(I_m + M)$ on $K_3$ and $K_4$ is invariant under all $|S_3| = 6$ and $|S_4| = 24$ vertex permutations \cite{morrison-peters-snyder2017}.
3. **Division-free quadratic geometric series and $\mathrm{Li}_{-2}$ moment.** For every $N \in \mathbb{N}$ and $p \in R$ \cite{bressler-nest-tsygan2002a},
   $$
     (1 - p)^3 \sum_{n=1}^N n^2 p^n \;=\; p(1 + p) - p^{N+1}\bigl((N + 1)^2 - (2N^2 + 2N - 1)p + N^2 p^2\bigr).
   $$
   In $\mathbb{Q}[[X]]$, $(1 - X)^3 \sum_{n \ge 1} n^2 X^n = X(1 + X)$ and $\sum_{n \ge 1} n^2 X^n = X(1 + X) \sum_{k \ge 0} \frac{(k + 1)(k + 2)}{2} X^k$; over $K$ at $p = q^{-1}$ ($q \neq 0, 1$, $\hbar_q := 1 - q^{-1}$, [aether deformation parameter](#def:aether-parameter)), $\mathrm{Li}_{-2}(p) := p(1 + p)/(1 - p)^3$ satisfies $q\,\mathrm{Li}_{-2}(q^{-1}) = (1 + q^{-1})/\hbar_q^3$.

*Scope.* Numerical evaluations of $\mathrm{Li}_{-2}(q^{-1})$ and $q\,\mathrm{Li}_{-2}(q^{-1})$ at any particular real deformation value are specialisations of the closed form in Item 3 rather than part of the algebraic identity.
