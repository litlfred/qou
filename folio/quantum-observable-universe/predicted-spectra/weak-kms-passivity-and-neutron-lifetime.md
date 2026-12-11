Let $R$ be a commutative ring, let $q \in R^\times$ be a unit with balanced two-strand trace $[2]_q = q + q^{-1}$, balanced three-strand trace $[3]_q = q^2 + 1 + q^{-2}$, and unimodular skein step $h_A = q - q^{-1}$ ([substrate parameter](#def:aether-parameter)), and let $F$ be a field of characteristic zero.

1. **Division-free reflection-depleted axial identity.**
   In every commutative ring $R$, the Laurent identity

   $$
     [2]_q^2 - 1 \;=\; (q + q^{-1})^2 - 1 \;=\; q^2 + 1 + q^{-2} \;=\; [3]_q
   $$

   and the skein excess identity $4[3]_q - 3[2]_q^2 = h_A^2$ hold identically. Combining the symmetric-cube spin--flavour expectation $\langle p_\uparrow \mid \sum_{i=1}^3 \sigma_z^{(i)}\tau_3^{(i)} \mid p_\uparrow \rangle / \langle p_\uparrow \mid p_\uparrow \rangle = \tfrac{5}{3}$ on $\operatorname{Sym}^3(\mathbb{Q}^4)$ with subtraction of the $(2,1)$ reflection-block weight $[2]_q^{-2}$ over $F^\times$ gives the bar-invariant axial coupling

   $$
     g_A^{(0)}(q)
     \;=\; \frac{5}{3}\!\left(1 - \frac{1}{[2]_q^2}\right)
     \;=\; \frac{5}{3}\,\frac{[3]_q}{[2]_q^2},
     \qquad
     g_A^{(0)}(q^{-1}) = g_A^{(0)}(q).
   $$

2. **Cleared-denominator Cayley Cabibbo unitarity.**
   With collision weight $P_q^{\mathrm{coll}} = (h_A / [2]_q)^2$ over $F^\times$ whenever $[2]_q \neq 0$ and $[2]_q^2 + 4h_A^2 = 5h_A^2 + 4 \neq 0$, the Cayley rational weights

   $$
     V_{ud}(q)^2 \;=\; \frac{[2]_q^2}{[2]_q^2 + 4h_A^2},
     \qquad
     V_{u,s}(q)^2 \;=\; \frac{4h_A^2}{[2]_q^2 + 4h_A^2}
   $$

   satisfy cleared-denominator normalisation $([2]_q^2 + 4h_A^2)V_{ud}(q)^2 = [2]_q^2$, Padé inversion $V_{ud}(q)^2(1 + 4P_q^{\mathrm{coll}}) = 1$, and exact two-generation unitarity $V_{ud}(q)^2 + V_{u,s}(q)^2 = 1$. Over any strict ordered field, $q > 0$ implies $0 < V_{ud}(q)^2 \le 1$.

3. **Ground-state KMS passivity and exact baryon ground-state stability.**
   Over any strict ordered commutative ring $R$, let $E_0 \le E_1 \le \dots \le E_m$ be an ordered spectrum in the superselected $B = 1$ baryon sector with ground-state occupation $p^{(0)} = (1, 0, \dots, 0)$. Following **Wiesław Pusz** and **Stanisław Lech Woronowicz** \cite{pusz-woronowicz1978}, every doubly stochastic transition matrix $W$ ($W_{ij} \ge 0$, $\sum_i W_{ij} = 1$, $\sum_j W_{ij} = 1$) satisfies non-negative work extraction

   $$
     \sum_{i=0}^{m} \Bigl(\sum_{j=0}^{m} W_{ij} p_j^{(0)}\Bigr) E_i - \sum_{i=0}^{m} p_i^{(0)} E_i
     \;=\; \sum_{i=0}^{m} W_{i0}(E_i - E_0) \;\ge\; 0,
   $$

   and the **Herman Feshbach** \cite{feshbach1958} open-channel decay set $\{i : E_i < E_0\}$ is empty, forcing exact vanishing of the proton decay width $\Gamma_p = \sum_{E_i < E_0} \gamma_i = 0$ for arbitrary partial channel weights $\gamma_i$.

4. **Conditional free-neutron Fermi inverse-lifetime bridge.**
   Over a strict ordered field $K$ equipped with period symbol $p > 0$, deformation unit $q > 0$, Bring--Schwinger electroweak ratio $\alpha_v = m_p / v > 0$ solving $1/\alpha_v = T_{\mathrm{EW}}(p, q) - \alpha_v H(p, q)(1 - \hbar_q^2 \alpha_v)$, positive mass and action scales $(m_e, m_p, \hbar)$, relativistic phase-space integral $f > 0$ ([hadron half-life](#def:hadron-half-life)), and radiative factor $r_{\mathrm{rad}} = (1 + \delta_R')(1 + \Delta_R^V) > 0$ of the standard rate law, the cleared Fermi rate relation $\Gamma_n (4p^3 \hbar m_p^4) = \alpha_v^4 m_e^5 V_{ud}(q)^2 (1 + 3g_A^{(0)}(q)^2) f\, r_{\mathrm{rad}}$ and $\tau_n \Gamma_n = 1$ imply $\Gamma_n > 0$, $\tau_n > 0$, and

   $$
     \tau_n\,\alpha_v^4\,m_e^5\,V_{ud}(q)^2\bigl(1 + 3g_A^{(0)}(q)^2\bigr)\,f\,r_{\mathrm{rad}}
     \;=\; 4\,p^3\,\hbar\,m_p^4.
   $$

## Remark on the measured values (a measured comparison)

This comparison is not part of the statement or its proof. Evaluating at the proton-anchored parameter $q_0 \approx 1.10997858275138$ ([calibration inputs](#rem:calibration-inputs)) with exact SI reduced Planck constant $\hbar = h / (2\pi e \cdot 10^6) \approx 6.58211957 \times 10^{-22}\;\mathrm{MeV\cdot s}$, derived Bring--Schwinger Fermi constant $G_F = \alpha_v^2 / (\sqrt{2}\,m_p^2) \approx 1.16637877 \times 10^{-5}\;\mathrm{GeV}^{-2}$ ($N_v \approx 262.418169$), and **Heinrich Behrens** and **Wolfgang Bühring** \cite{behrens-buhring1982} Dirac Coulomb phase space $f_C = 1.6887$ alongside bare relativistic phase space $f_0(W_0) \approx 1.636099$ ([transition energy](#def:Q-value-transition), [beta decay as crossing change](#def:beta-decay-skein)) yields:

| Observable | Conditional expression | Value at $q_0$ | Experimental reference | Residual |
|:---|:---|---:|---:|---:|
| Axial-vector coupling $g_A^{(0)}$ | $\tfrac{5}{3}\bigl([3]_{q_0}/[2]_{q_0}^2\bigr)$ | $1.25450$ | $1.2754(13)$ | $-1.64\%$ |
| Cabibbo matrix element $\|V_{ud}\|$ | $(1 + 4P_{q_0}^{\mathrm{coll}})^{-1/2}$ | $0.97906$ | $0.97373(31)$ | $+0.55\%$ |
| Proton total decay width $\Gamma_p$ | $\sum_{E_i < E_0} \gamma_i$ ($B = 1$ ground state) | $0\;\mathrm{MeV}$ | $< 5.79 \times 10^{-66}\;\mathrm{MeV}$ | Exact ($0$) |
| Neutron lifetime $\tau_n^{\mathrm{bare}}$ | $\hbar / \Gamma_n(f_0)$ (bare phase space $f_0$) | $959.71\;\mathrm{s}$ | $878.4(5)\;\mathrm{s}$ | $+9.26\%$ |
| Neutron lifetime $\tau_n^{f_C}$ | $\hbar / \Gamma_n(f_C)$ (Coulomb phase space $f_C$) | $929.82\;\mathrm{s}$ | $878.4(5)\;\mathrm{s}$ | $+5.85\%$ |

The two lifetime rows take the radiative factor $r_{\mathrm{rad}} = 1$.

By contrast, an undressed ten-crossing power $(P_{q_0}^{\mathrm{coll}})^{10} \approx 2.18 \times 10^{-20}$ or half-angle power $(\tanh^2(\tfrac{1}{2}\ln q_0))^{10} \approx 2.19 \times 10^{-26}$ on $T_{3,5}$ differs by ten orders of magnitude from $(G_F m_p^2)^2 = 1/(2N_v^4) \approx 1.05 \times 10^{-10}$, isolating the Bring--Schwinger fixed point $N_v$ rather than a naive ten-fold power as the electroweak amplitude scale.
