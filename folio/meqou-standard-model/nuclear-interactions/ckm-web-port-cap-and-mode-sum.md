> *General Volume 0 foundation:* The model-independent statement holds in general as [#meqou-foundations:prop:sl3-web-port-budget-and-polylog-moment](#meqou-foundations:prop:sl3-web-port-budget-and-polylog-moment); here we record its Standard Model nuclear-sector specialisation.

Let $R$ be a commutative ring with invertible parameter $q \in R^\times$ ($q q^{-1} = 1$), $[2]_q := q + q^{-1}$, and $[3]_q := q^2 + 1 + q^{-2}$, and let $K$ be a strict ordered field.

1. **$\mathfrak{sl}_3$ web valence and $3A$ port-cap discharge.** A colour-singlet baryon ket in $\mathrm{Inv}_{\mathfrak{sl}_3}(V^{\otimes 3})$ is a trivalent $(0, 3)$-web with $3$ fundamental ports (handshaking bound $\lfloor 3A / 2\rfloor \ge 3\lfloor A / 2\rfloor$ across $A$ nodes), whereas a baryon density operator in $\mathrm{End}_{\mathfrak{sl}_3}(V^{\otimes 3})$ is a $(3, 3)$-web with $6 = 2 \times 3$ fundamental ports ($3$ conjugate quark--antiquark strand-pair ports), both satisfying the $\mathfrak{sl}_3$ neutrality congruence $(\text{out} - \text{in}) \equiv 0 \pmod 3$. For every symmetric zero-diagonal matrix $W \in M_A(R)$,

$$
\sum_{i=1}^A \sum_{j=1}^A W_{ij} = 2 \sum_{1 \le i < j \le A} W_{ij}.
$$

Over $K$, both the $6$-port vertex budget $\sum_j W_{ij} \le 6$ and the $3$-strand-pair port-sharing rule $\mathrm{cap}(d) := \min(1, 3/d)$ on any nonnegative symmetric zero-diagonal adjacency matrix $A_{\mathrm{adj}}$ ($d_i := \sum_k (A_{\mathrm{adj}})_{ik}$, $W^{\mathrm{eff}}_{ij} \le (A_{\mathrm{adj}})_{ij}(\mathrm{cap}(d_i) + \mathrm{cap}(d_j))/2$) enforce

$$
\sum_{1 \le i < j \le A} W^{\mathrm{eff}}_{ij} \le 3A.
$$

On $K_A$ where each inter-nucleon bond consumes one conjugate strand pair ($2(A - 1)$ ports per node), $A = 4$ achieves exact $6$-port saturation ($2(4 - 1) = 6$), whereas $A = 5$ requires $2(5 - 1) = 8 > 6$ ports and is excluded.

2. **Elliptic $\mathfrak{sl}_3$ web reductions and $S_3 / S_4$ permutation invariance.** Over $R$, $[2]_q^2 - [3]_q = 1$; with pivotal weights $K_{\mathrm{piv}} = \mathrm{diag}(q^2, 1, q^{-2})$ on $R^3$, every off-diagonal Chevalley root stem $E_{ij}$ ($i \neq j$) satisfies $\mathrm{tr}_q(E_{ij}) = 0$ (tadpole vanishing), $\mathrm{tr}_q(I_3) = [3]_q$ (circle evaluation), the meridian bigon generator satisfies $U_{\mathrm{mer}}^2 = [2]_q U_{\mathrm{mer}}$, and on $R^3 \otimes R^3$ the meridian cup-cap operator $E_{\mathrm{mer}}$ satisfies $E_{\mathrm{mer}}^2 = [3]_q E_{\mathrm{mer}}$ while double-cap contraction evaluates the elliptic square resolution $I_{\parallel} + E_{\mathrm{mer}}$ to $[3]_q + [3]_q^2 = [2]_q^2 [3]_q$ [cautis-kamnitzer-morrison2014]. Every spherical pairwise web functional and port determinant $\det(I_A + M)$ on $K_3$ and $K_4$ is invariant under all $|S_3| = 6$ and $|S_4| = 24$ vertex permutations [morrison-peters-snyder2017], eliminating the $6! \times 2 = 1{,}440$ sequential braid-word bond orderings on $K_4$.

3. **Division-free 3D orbital mode-sum moment.** For every $N \in \mathbb{N}$ and $p \in R$ [bressler-nest-tsygan2002a],

$$
(1 - p)^3 \sum_{n=1}^N n^2 p^n = p(1 + p) - p^{N+1}\bigl((N + 1)^2 - (2N^2 + 2N - 1)p + N^2 p^2\bigr).
$$

In the formal power-series ring $\mathbb{Q}[[X]]$, $(1 - X)^3 \sum_{n \ge 1} n^2 X^n = X(1 + X)$ and $\sum_{n \ge 1} n^2 X^n = X(1 + X) \sum_{k \ge 0} \frac{(k + 1)(k + 2)}{2} X^k$. Over $K$ at $p = q^{-1}$ ($q \neq 0, 1$, $\hbar_q := 1 - q^{-1}$) for the [aether deformation parameter](#meqou-foundations:def:aether-parameter), $\mathrm{Li}_{-2}(p) := p(1 + p)/(1 - p)^3$ and $\mathcal{M}_1(q) := q\,\mathrm{Li}_{-2}(q^{-1}) = (1 + q^{-1})/\hbar_q^3$.

**Evaluation at the input $q_0$.** The :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q_0$ is an input, so the following values are an evaluation of the closed form in item 3, not part of the proposition: $1760 < \mathrm{Li}_{-2}(q_0^{-1}) < 1761$ and $1954 < \mathcal{M}_1(q_0) < 1955$.
