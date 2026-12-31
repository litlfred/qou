*Let $R$ be a strictly ordered :refterm[commutative ring]{#commutative-ring}. Then the following four families of nuclear pairing, odd–even mass-staggering, quasiparticle-gap, and Kramers-scaling laws hold over $R$:*

1. *Exact three-point and four-point odd–even mass-staggering identities.* For every $c_0, c_1, n, \Delta \in R$, the centered second difference annihilates any linear binding trend, extracts $2\Delta$ for both even and odd nucleon-number parities, and vanishes identically upon magic-shell pairing collapse ($\Delta = 0$):
   $$
     2(c_0 + c_1 n) - (c_0 + c_1(n - 1)) - (c_0 + c_1(n + 1)) = 0,
   $$
   $$
     2(c_0 + c_1 n + \Delta) - (c_0 + c_1(n - 1)) - (c_0 + c_1(n + 1)) = 2\Delta,
   $$
   $$
     -\bigl(2(c_0 + c_1 n) - (c_0 + c_1(n - 1) + \Delta) - (c_0 + c_1(n + 1) + \Delta)\bigr) = 2\Delta,
   $$
   $$
     2(c_0 + c_1 n + 0) - (c_0 + c_1(n - 1)) - (c_0 + c_1(n + 1)) = 0.
   $$
   On a quadratic background $B_{\mathrm{sm}}(k) = c_0 + c_1 k + c_2 k^2$ with pairing offsets $p_-, p_0, p_+ \in R$, the three-point estimator acquires the exact curvature bias
   $$
     2(B_{\mathrm{sm}}(n) + p_0) - (B_{\mathrm{sm}}(n - 1) + p_-) - (B_{\mathrm{sm}}(n + 1) + p_+) = -2 c_2 + (2 p_0 - p_- - p_+).
   $$
   Subtracting consecutive three-point estimators yields the cleared four-point difference, which annihilates every quadratic background identically ($= 0$) and isolates $4\Delta$ without curvature contamination when even sites carry $+\Delta$ and odd sites carry $0$.

2. *BCS quasiparticle energy bounds, even–even $0^+$ gap, pair-amplitude ceiling, and magic-shell floor.* Whenever $E_k, \varepsilon_k, \lambda, \Delta \in R$ satisfy the BCS quasiparticle dispersion $E_k^2 = (\varepsilon_k - \lambda)^2 + \Delta^2$ \cite{bardeen-cooper-schrieffer1957,bohr-mottelson-pines1958}, necessarily $\Delta^2 \le E_k^2$; if $E_k > 0$ and $\Delta \ge 0$, then $\Delta \le E_k$, and strictly $\Delta < E_k$ whenever $\varepsilon_k \neq \lambda$. For any two positive quasiparticle energies $E_1, E_2 > 0$ obeying $E_j^2 = (\varepsilon_j - \lambda)^2 + \Delta^2$ with $\Delta \ge 0$, the intrinsic two-quasiparticle excitation satisfies $2\Delta \le E_1 + E_2$. Whenever $u^2, v^2 \in R$ satisfy normalization $u^2 + v^2 = 1$, the pair-amplitude product obeys $4 u^2 v^2 \le 1$. Finally, if a magic-shell gap $\delta_{\mathrm{gap}} \in R$ satisfies $\delta_{\mathrm{gap}}^2 \le 4(\varepsilon_k - \lambda)^2$ and $E_k^2 = (\varepsilon_k - \lambda)^2 + \Delta^2$, then $\delta_{\mathrm{gap}}^2 \le 4 E_k^2$.

3. *Cleared Kramers $A^{-1/2}$ pairing law and Bohr–Mottelson proportionality.* Under the cleared Kramers law $4 A \Delta^2 = 9 w_{\mathrm{tet}}^2$:
   - *Strict mass antitonicity:* whenever $0 < A_1 < A_2$, $\Delta_1, \Delta_2 > 0$, $4 A_1 \Delta_1^2 = 9 w_{\mathrm{tet}}^2$, and $4 A_2 \Delta_2^2 = 9 w_{\mathrm{tet}}^2$, necessarily $\Delta_2 < \Delta_1$.
   - *Strict tetrahedral-weight monotonicity:* whenever $A, \Delta_1, \Delta_2 > 0$, $0 < w_1 < w_2$, $4 A \Delta_1^2 = 9 w_1^2$, and $4 A \Delta_2^2 = 9 w_2^2$, necessarily $\Delta_1 < \Delta_2$.
   - *Mass-independent proportionality to Bohr–Mottelson \cite{bohr-mottelson1969}:* whenever $A > 0$, $4 A \Delta_{\mathrm{Kram}}^2 = 9 w_{\mathrm{tet}}^2$, and $A \Delta_{\mathrm{BM}}^2 = 144$, eliminating $A$ yields $64 \Delta_{\mathrm{Kram}}^2 = w_{\mathrm{tet}}^2 \Delta_{\mathrm{BM}}^2$.

4. *Even–even, odd-$A$, and odd–odd binding hierarchy and :refterm[neutron]{#neutron}-separation staggering.* For every $\Delta > 0$ and every $B_0, M_{\mathrm{sm}}, c_0, c_1, n \in R$:
   - the binding hierarchy satisfies $B_0 - \Delta < B_0 < B_0 + \Delta$ with $(B_0 + \Delta) - (B_0 - \Delta) = 2\Delta$;
   - the isobaric mass-parabola splitting satisfies $M_{\mathrm{sm}} - \Delta < M_{\mathrm{sm}} + \Delta$ with $(M_{\mathrm{sm}} + \Delta) - (M_{\mathrm{sm}} - \Delta) = 2\Delta$;
   - on a linear background $c_0 + c_1 k$ with $+\Delta$ on even sites, the one-neutron separation energies $S_n^{\mathrm{even}} = (c_0 + c_1 n + \Delta) - (c_0 + c_1(n - 1))$ and $S_n^{\mathrm{odd}} = (c_0 + c_1(n + 1)) - (c_0 + c_1 n + \Delta)$ satisfy $S_n^{\mathrm{odd}} < S_n^{\mathrm{even}}$ and $S_n^{\mathrm{even}} - S_n^{\mathrm{odd}} = 2\Delta$.

*Reading.* This theorem separates the purely algebraic laws of nuclear pairing from mean-field dynamics: curvature cancellation in $\Delta^{(4)}$, the $2\Delta$ even–even excitation threshold, the $4 u^2 v^2 \le 1$ pair-amplitude ceiling, strict mass antitonicity of the Kramers $A^{-1/2}$ law, and the exact $2\Delta$ separation-energy stagger all hold in every strictly ordered $R$ without square roots or division. Zero-parameter numerical benchmarks against AME2020 isotopic chains are recorded in the comparison remark below.
