*Let $R$ be a strictly ordered :refterm[commutative ring]{#commutative-ring}. Then the following four families of algebraic staggering, BCS quasiparticle, conditional scaling, and parity-shift identities hold over $R$:*

1. *Exact three-point and four-point odd–even mass-staggering identities.* For every $c_0, c_1, n, \Delta \in R$, the centered second difference annihilates any linear binding trend and extracts $2\Delta$ for both even and odd nucleon-number parities (vanishing when $\Delta = 0$):
   $$
     2(c_0 + c_1 n) - (c_0 + c_1(n - 1)) - (c_0 + c_1(n + 1)) = 0,
   $$
   $$
     2(c_0 + c_1 n + \Delta) - (c_0 + c_1(n - 1)) - (c_0 + c_1(n + 1)) = 2\Delta,
   $$
   $$
     -\bigl(2(c_0 + c_1 n) - (c_0 + c_1(n - 1) + \Delta) - (c_0 + c_1(n + 1) + \Delta)\bigr) = 2\Delta.
   $$
   On a quadratic background $B_{\mathrm{sm}}(k) = c_0 + c_1 k + c_2 k^2$ with pairing offsets $p_-, p_0, p_+ \in R$, the three-point estimator acquires the exact curvature bias
   $$
     2(B_{\mathrm{sm}}(n) + p_0) - (B_{\mathrm{sm}}(n - 1) + p_-) - (B_{\mathrm{sm}}(n + 1) + p_+) = -2 c_2 + (2 p_0 - p_- - p_+).
   $$
   Subtracting consecutive three-point estimators yields the cleared four-point difference, which annihilates every quadratic background identically ($= 0$) and isolates $4\Delta$ without curvature contamination when even sites carry $+\Delta$ and odd sites carry $0$.

2. *BCS quasiparticle energy bounds, even–even $0^+$ gap, pair-amplitude ceiling, and magic-shell floor.* Whenever $E_k, \varepsilon_k, \lambda, \Delta \in R$ satisfy the assumed BCS quasiparticle dispersion $E_k^2 = (\varepsilon_k - \lambda)^2 + \Delta^2$ \cite{bardeen-cooper-schrieffer1957,bohr-mottelson-pines1958}, necessarily $\Delta^2 \le E_k^2$; if $E_k > 0$ and $\Delta \ge 0$, then $\Delta \le E_k$, and strictly $\Delta < E_k$ whenever $\varepsilon_k \neq \lambda$. For any two positive quasiparticle energies $E_1, E_2 > 0$ obeying $E_j^2 = (\varepsilon_j - \lambda)^2 + \Delta^2$ with $\Delta \ge 0$, the intrinsic two-quasiparticle excitation satisfies $2\Delta \le E_1 + E_2$. Whenever $u^2, v^2 \in R$ satisfy normalization $u^2 + v^2 = 1$, the pair-amplitude product obeys $4 u^2 v^2 \le 1$. Finally, if a magic-shell gap $\delta_{\mathrm{gap}} \in R$ satisfies $\delta_{\mathrm{gap}}^2 \le 4(\varepsilon_k - \lambda)^2$ and $E_k^2 = (\varepsilon_k - \lambda)^2 + \Delta^2$, then $\delta_{\mathrm{gap}}^2 \le 4 E_k^2$.

3. *Consequences of the assumed Kramers scaling hypothesis $4 A \Delta^2 = 9 w_{\mathrm{tet}}^2$.* Taking $4 A \Delta^2 = 9 w_{\mathrm{tet}}^2$ as an explicit **hypothesis** (corresponding to the **selected** prefactor $\tfrac{3}{2}$ in $\Delta = \tfrac{3}{2} w_{\mathrm{tet}} / \sqrt{A}$, not derived here):
   - *Strict mass antitonicity:* whenever $0 < A_1 < A_2$, $\Delta_1, \Delta_2 > 0$, $4 A_1 \Delta_1^2 = 9 w_{\mathrm{tet}}^2$, and $4 A_2 \Delta_2^2 = 9 w_{\mathrm{tet}}^2$, necessarily $\Delta_2 < \Delta_1$.
   - *Strict tetrahedral-weight monotonicity:* whenever $A, \Delta_1, \Delta_2 > 0$, $0 < w_1 < w_2$, $4 A \Delta_1^2 = 9 w_1^2$, and $4 A \Delta_2^2 = 9 w_2^2$, necessarily $\Delta_1 < \Delta_2$.
   - *Elimination of $A$ against the empirical Bohr–Mottelson hypothesis \cite{bohr-mottelson1969}:* assuming both $4 A \Delta_{\mathrm{Kram}}^2 = 9 w_{\mathrm{tet}}^2$ and $A \Delta_{\mathrm{BM}}^2 = 144$ with $A > 0$, eliminating $A$ yields $64 \Delta_{\mathrm{Kram}}^2 = w_{\mathrm{tet}}^2 \Delta_{\mathrm{BM}}^2$.

4. *Parity-shifted binding and mass definitions and :refterm[neutron]{#neutron}-separation staggering.* For every $\Delta > 0$ and every $B_0, M_{\mathrm{sm}}, c_0, c_1, n \in R$:
   - *(Definition restatements.)* Defining the parity-shifted binding energies $B_{\mathrm{oo}} := B_0 - \Delta$, $B_{\mathrm{eo}} := B_0$, $B_{\mathrm{ee}} := B_0 + \Delta$ and isobaric mass parabolas $M_{\mathrm{ee}} := M_{\mathrm{sm}} - \Delta$, $M_{\mathrm{oo}} := M_{\mathrm{sm}} + \Delta$ immediately yields $B_{\mathrm{oo}} < B_{\mathrm{eo}} < B_{\mathrm{ee}}$, $M_{\mathrm{ee}} < M_{\mathrm{oo}}$, and $B_{\mathrm{ee}} - B_{\mathrm{oo}} = M_{\mathrm{oo}} - M_{\mathrm{ee}} = 2\Delta$.
   - *Separation-energy difference:* on a linear background $c_0 + c_1 k$ with $+\Delta$ on even sites, the one-neutron separation energies $S_n^{\mathrm{even}} := (c_0 + c_1 n + \Delta) - (c_0 + c_1(n - 1))$ and $S_n^{\mathrm{odd}} := (c_0 + c_1(n + 1)) - (c_0 + c_1 n + \Delta)$ satisfy $S_n^{\mathrm{odd}} < S_n^{\mathrm{even}}$ and $S_n^{\mathrm{even}} - S_n^{\mathrm{odd}} = 2\Delta$.

*Reading.* This theorem isolates the purely algebraic difference-filter, BCS-dispersion, and conditional scaling consequences in every strictly ordered commutative ring $R$ without square roots or division. Both the Kramers scaling relation $4 A \Delta^2 = 9 w_{\mathrm{tet}}^2$ (with its selected factor $\tfrac{3}{2}$) and the BCS pairing strength $G_0 = 5 w_{\mathrm{tet}}$ are selected model inputs rather than derivations from the ring axioms; numerical benchmarks against AME2020 isotopic chains are recorded in the comparison remark below.
