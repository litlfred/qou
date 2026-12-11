Let $R$ be a commutative ring and let $K$ be a strict ordered field.

1. **Dineutron ($A = 2$, $S = 0$ reciprocal port) and FCC Gershgorin positivity.** For every $q \in K$ with $q > 0$ and $q \neq 1$, $(q - 1)^2 > 0$ implies $q + q^{-1} > 2$, so the singlet susceptibility $\chi_{nn}(q) := \frac{2}{q + q^{-1}}$ satisfies $0 < \chi_{nn}(q) < 1$ and $\delta\chi_{nn}(q) := \chi_{nn}(q) - 1 = -\frac{(q - 1)^2}{q^2 + 1} < 0$, with $2 \times 2$ port determinant $\det \mathcal{L}_{2n} = 1 + 2\delta\chi_{nn}(q) < 1$. Whenever moreover $q + q^{-1} < \frac{48}{23}$ (a neighbourhood of $q = 1$), $\chi_{nn}(q) > \frac{23}{24}$, so $-\frac{1}{24} < \delta\chi_{nn}(q) < 0$, and every lattice vertex of coordination degree $d \le 12$ satisfies strict Gershgorin diagonal dominance $(1 + d\,\delta\chi_{nn}(q)) - d\,(-\delta\chi_{nn}(q)) = 1 + 2 d\,\delta\chi_{nn}(q) > 0$.

**Evaluation at the input $q_0$.** The :refterm[aether deformation parameter]{#aether-parameter} $q_0$ is an input, so the following is an evaluation of item 1, not part of the proposition, with no Lean: $\frac{99458}{100000} < \chi_{nn}(q_0) < \frac{99459}{100000}$, hence $q_0 + q_0^{-1} < \frac{48}{23}$ and the Gershgorin bound of item 1 holds at $q_0$.

2. **Deuteron ($A = 2$, $S = 1, T = 0$ Tellegen gyrator port).** Over $R$, the skew-symmetric two-port Tellegen gyrator $G_{\mathrm{gyr}}(g) = \begin{pmatrix} 0 & g \\ -g & 0 \end{pmatrix}$ satisfies $G_{\mathrm{gyr}}(g)^T = -G_{\mathrm{gyr}}(g)$, lossless zero power $x^T G_{\mathrm{gyr}}(g) x = 0$, $\det(I_2 + G_{\mathrm{gyr}}(g)) = 1 + g^2$, and $\det \mathcal{L}_{2\mathrm{H}} = 1 + 2\delta\chi_{np} + g_{np}^2$ [foster1924]. Over $K$, every $g_{np} \neq 0$ with $\delta\chi_{np} \ge 0$ gives $\det \mathcal{L}_{2\mathrm{H}} > 1$.

3. **Three-body residual $b_3$ sign dichotomy ($P_3$ versus $K_3$) and tetrahedral $K_4$ Pfaffian.** Over $R$:
   - On the open $2$-edge chain $P_3$ (no closed $3$-cycle), $\det(I_3 + G_{P_3}(g_{12}, g_{23})) = 1 + g_{12}^2 + g_{23}^2 = (1 + g_{12}^2)(1 + g_{23}^2) - g_{12}^2 g_{23}^2$, and for the full Laplacian-plus-gyrator chain matrix $\mathcal{L}_{3,\mathrm{chain}}$,

$$
\det \mathcal{L}_{3,\mathrm{chain}} - (\det \mathcal{L}_{2\mathrm{H}})^2 = -\delta\chi_{np}^2 - g_{np}^4 - 2\delta\chi_{np} g_{np}^2 = -(\delta\chi_{np} + g_{np}^2)^2.
$$

   - On the closed triangle $K_3$, because $(1, 1, 1)^T$ lies in the kernel of both the graph Laplacian and the cyclic Tellegen circulation $G_\triangle(g_{\mathrm{tri}})$, all $\delta\chi \cdot g_{\mathrm{tri}}^2$ cross-terms cancel identically:

$$
\det \mathcal{L}_{K_3} = (1 + 2\delta\chi_{nn} + \delta\chi_{np})(1 + 3\delta\chi_{np}) + 3 g_{\mathrm{tri}}^2.
$$

   At orthogonal Borromean cheek quadrature $k^2 = 2$ ($g_{\mathrm{tri}}^2 = 2 g_{np}^2$), $(1 + 4 g_{np}^2) - (1 + g_{np}^2)^2 = g_{np}^2(2 - g_{np}^2) > 0$ for $0 < g_{np}^2 < 2$ over $K$.
   - On the tetrahedral graph $K_4$, $\det(I_4 + G_{K_4}) = 1 + \sum_{0 \le i < j \le 3} g_{ij}^2 + (g_{01} g_{23} - g_{02} g_{13} + g_{03} g_{12})^2$ [weyl1923, cautis-kamnitzer-morrison2014].

4. **Conditional light-binding signs.** Conditional on [the port-reduction conjecture](#conj:kirchhoff-tellegen-port-reduction-hypothesis) over $K$, the reduced observables satisfy $B({}^2n) < 0$, $B({}^2\mathrm{H}) > 0$, $b_3(P_3) < 0$, and $b_3(K_3) > 0$.

## Comparison with experiment

Evaluating the port matrices at 85 decimal places at the proton-anchored [substrate parameter](#def:aether-parameter) $q_0 \approx 1.10997858$ with base-$q_0$ energy scale $\Lambda_q / \ln q_0 = 8 G_q^{\sinh}(q_0) m_e / \ln q_0 \approx 35.8942\;\mathrm{MeV}$ ($G_q^{\sinh}(q_0) \approx 0.916154$, $\Lambda_q \approx 3.74523\;\mathrm{MeV}$ versus classical $8 G m_e \approx 3.74446\;\mathrm{MeV}$), $\delta\chi_{np} = -\frac{5}{3}\delta\chi_{nn} \approx +0.009032$, and $g_{np} = q_0 - q_0^{-1} \approx 0.209060$, conditional on [the port-reduction conjecture](#conj:kirchhoff-tellegen-port-reduction-hypothesis) with zero fitted parameters:

- **Dineutron (${}^2n$):** $\chi_{nn}(q_0) \approx 0.994581$, $|\delta\chi_{nn}(q_0)| \approx 0.005419 < 1/24$, $\det \mathcal{L}_{2n} \approx 0.989162 < 1$, and $B({}^2n) \approx -0.3911\;\mathrm{MeV} < 0$, consistent with the absence of a bound dineutron state.
- **Deuteron (${}^2\mathrm{H}$):** $\det \mathcal{L}_{2\mathrm{H}} \approx 1.061764 > 1$ and $B({}^2\mathrm{H}) \approx 2.1514\;\mathrm{MeV}$ ($-3.29\%$ relative to AME2020 \cite{ame2020} $2.2246\;\mathrm{MeV}$; $2.1546\;\mathrm{MeV}$, $-3.15\%$, under the $\frac{5}{3}([2]_{q_0}/2 - 1)$ susceptibility shift).
- **Three-body residual ($P_3$ versus $K_3$ in ${}^3\mathrm{H}$):** On the open chain $P_3$, $B(P_3) \approx 4.2141\;\mathrm{MeV}$ and $b_3(P_3) = B(P_3) - 2 B({}^2\mathrm{H}) \approx -0.0887\;\mathrm{MeV} < 0$ (strictly sub-additive). Closing $K_3$ yields $B({}^3\mathrm{H}) \approx 5.2145\;\mathrm{MeV}$ ($-38.52\%$) at unenhanced $k = 1$, $B({}^3\mathrm{H}) \approx 9.0699\;\mathrm{MeV}$ ($+6.93\%$ relative to AME2020 $8.4818\;\mathrm{MeV}$, with super-additive $b_3 \approx +5.1583\;\mathrm{MeV} > 0$) under orthogonal Borromean cheek quadrature $k = \sqrt{2}$, and $15.7242\;\mathrm{MeV}$ ($+85.39\%$ overshoot) under excluded coherent amplitude addition $k = 2$.
- **Tetrahedral $K_4$ (${}^4\mathrm{He}$):** Evaluating the $6$-edge tetrahedral gyrator matrix at three-face quadrature $k = \sqrt{3}$ gives $B({}^4\mathrm{He}) \approx 25.1048\;\mathrm{MeV}$ ($-11.28\%$ relative to AME2020 $28.2957\;\mathrm{MeV}$ prior to $3$-cell volume terms).
