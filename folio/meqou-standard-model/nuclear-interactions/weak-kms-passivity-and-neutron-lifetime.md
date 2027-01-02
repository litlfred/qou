Let $R$ be a commutative ring, let $q \in R^\times$ be a unit with balanced two-strand trace $[2]_q = q + q^{-1}$, balanced three-strand trace $[3]_q = q^2 + 1 + q^{-2}$, and unimodular skein step $h_A = q - q^{-1}$ ([aether deformation parameter](#meqou-foundations:def:aether-parameter)), and let $F$ be a field of characteristic zero.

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
   Over any strict ordered commutative ring $R$, let $E_0 \le E_1 \le \dots \le E_m$ be an ordered spectrum in the superselected $B = 1$ baryon sector with ground-state occupation $p^{(0)} = (1, 0, \dots, 0)$. By the passivity of the ground state \cite{pusz-woronowicz1978}, stated here in its doubly stochastic form, every doubly stochastic transition matrix $W$ ($W_{ij} \ge 0$, $\sum_i W_{ij} = 1$, $\sum_j W_{ij} = 1$) satisfies non-negative work extraction

   $$
     \sum_{i=0}^{m} \Bigl(\sum_{j=0}^{m} W_{ij} p_j^{(0)}\Bigr) E_i - \sum_{i=0}^{m} p_i^{(0)} E_i
     \;=\; \sum_{i=0}^{m} W_{i0}(E_i - E_0) \;\ge\; 0,
   $$

   and the **Herman Feshbach** \cite{feshbach1958} open-channel decay set $\{i : E_i < E_0\}$ is empty, forcing exact vanishing of the proton decay width $\Gamma_p = \sum_{E_i < E_0} \gamma_i = 0$ for arbitrary partial channel weights $\gamma_i$.

4. **Conditional free-neutron Fermi inverse-lifetime bridge.**
   Over a strict ordered field $K$ equipped with period symbol $p > 0$, deformation unit $q > 0$, Bring--Schwinger electroweak ratio $\alpha_v = m_p / v > 0$ solving $1/\alpha_v = T_{\mathrm{EW}}(p, q) - \alpha_v H(p, q)(1 - h^2 \alpha_v)$ with $h = q - q^{-1}$, positive mass and action scales $(m_e, m_p, \hbar)$, relativistic phase-space integral $f > 0$ ([hadron half-life](#def:hadron-half-life)), and radiative factor $r > 0$ (the QED factor $(1 + \delta_R')(1 + \Delta_R^V)$ of the rate law, an input like $f$), the cleared Fermi rate relation $\Gamma_n (4p^3 \hbar m_p^4) = \alpha_v^4 m_e^5 V_{ud}(q)^2 (1 + 3g_A^{(0)}(q)^2) f\,r$ and $\tau_n \Gamma_n = 1$ imply $\Gamma_n > 0$, $\tau_n > 0$, and

   $$
     \tau_n\,\alpha_v^4\,m_e^5\,V_{ud}(q)^2\bigl(1 + 3g_A^{(0)}(q)^2\bigr)\,f\,r
     \;=\; 4\,p^3\,\hbar\,m_p^4.
   $$

The evaluation of these expressions at the proton-anchored parameter, and its comparison with measured values, is in [the empirical comparison remark](#meqou-empirics:rem:weak-kms-neutron-lifetime-comparison); it is not part of the statement.
