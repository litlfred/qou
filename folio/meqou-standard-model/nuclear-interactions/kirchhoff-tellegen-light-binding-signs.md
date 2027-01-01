This remark collects what [the Kirchhoff--Tellegen port determinants](#prop:kirchhoff-tellegen-ckm-light-binding) give once the [port-reduction conjecture](#conj:kirchhoff-tellegen-port-reduction-hypothesis) and the input $q_0$ are brought in. None of it is part of the proposition.

**Evaluation at the input $q_0$**

The :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q_0$ is an input, so the following is an evaluation of item 1, not part of the proposition: $\frac{99458}{100000} < \chi_{nn}(q_0) < \frac{99459}{100000}$, hence $q_0 + q_0^{-1} < \frac{48}{23}$ and the Gershgorin bound of item 1 holds at $q_0$. The placement follows because $q \mapsto q + q^{-1}$ is increasing on $[1, \infty)$; bounding it at a rational enclosure of $q_0$ gives the two inequalities.

**Conditional light-binding signs**

Conditional on [the port-reduction conjecture](#conj:kirchhoff-tellegen-port-reduction-hypothesis) over $K$, the reduced observables satisfy $B({}^2n) < 0$, $B({}^2\mathrm{H}) > 0$, $b_3(P_3) < 0$, and $b_3(K_3) > 0$.

The reason: under [the port-reduction conjecture](#conj:kirchhoff-tellegen-port-reduction-hypothesis), strict monotonicity of $L$ on $(0, \infty)$ with $L(1) = 0$ and $E_{\mathrm{port}} > 0$ maps $\chi_{nn}(q) \in (0, 1)$ to $B({}^2n) < 0$, $1 + g_{np}^2 > 1$ to $B({}^2\mathrm{H}) > 0$, the open-chain determinant ratio $< 1$ to $b_3(P_3) < 0$, and the quadrature closed-triangle determinant ratio $> 1$ to $b_3(K_3) > 0$. The formal check of this step encodes the reduction in a simplified form, with the deuteron and three-body determinants taken without the susceptibility shifts, so it does not yet match the conjecture as stated, and the signs remain conditional.

**Comparison with experiment**

Evaluating the port matrices at 85 decimal places at the proton-anchored [aether deformation parameter](#meqou-foundations:def:aether-parameter) $q_0 \approx 1.10997858$ with base-$q_0$ energy scale $\Lambda_q / \ln q_0 = 8 G_q^{\sinh}(q_0) m_e / \ln q_0 \approx 35.8942\;\mathrm{MeV}$ ($G_q^{\sinh}(q_0) \approx 0.916154$, $\Lambda_q \approx 3.74523\;\mathrm{MeV}$ versus classical $8 G m_e \approx 3.74446\;\mathrm{MeV}$), $\delta\chi_{np} = -\frac{5}{3}\delta\chi_{nn} \approx +0.009032$, and $g_{np} = q_0 - q_0^{-1} \approx 0.209060$, conditional on [the port-reduction conjecture](#conj:kirchhoff-tellegen-port-reduction-hypothesis) with zero fitted parameters:

- **Dineutron (${}^2n$):** $\chi_{nn}(q_0) \approx 0.994581$, $|\delta\chi_{nn}(q_0)| \approx 0.005419 < 1/24$, $\det \mathcal{L}_{2n} \approx 0.989162 < 1$, and $B({}^2n) \approx -0.3911\;\mathrm{MeV} < 0$, consistent with the absence of a bound dineutron state.
- **Deuteron (${}^2\mathrm{H}$):** $\det \mathcal{L}_{2\mathrm{H}} \approx 1.061764 > 1$ and $B({}^2\mathrm{H}) \approx 2.1514\;\mathrm{MeV}$ ($-3.29\%$ relative to AME2020 \cite{ame2020} $2.2246\;\mathrm{MeV}$; $2.1546\;\mathrm{MeV}$, $-3.15\%$, under the $\frac{5}{3}([2]_{q_0}/2 - 1)$ susceptibility shift).
- **Three-body residual ($P_3$ versus $K_3$ in ${}^3\mathrm{H}$):** On the open chain $P_3$, $B(P_3) \approx 4.2141\;\mathrm{MeV}$ and $b_3(P_3) = B(P_3) - 2 B({}^2\mathrm{H}) \approx -0.0887\;\mathrm{MeV} < 0$ (strictly sub-additive). Closing $K_3$ yields $B({}^3\mathrm{H}) \approx 5.2145\;\mathrm{MeV}$ ($-38.52\%$) at unenhanced $k = 1$, $B({}^3\mathrm{H}) \approx 9.0699\;\mathrm{MeV}$ ($+6.93\%$ relative to AME2020 $8.4818\;\mathrm{MeV}$, with super-additive $b_3 \approx +5.1583\;\mathrm{MeV} > 0$) under orthogonal Borromean cheek quadrature $k = \sqrt{2}$, and $15.7242\;\mathrm{MeV}$ ($+85.39\%$ overshoot) under excluded coherent amplitude addition $k = 2$.
- **Tetrahedral $K_4$ (${}^4\mathrm{He}$):** Evaluating the $6$-edge tetrahedral gyrator matrix at three-face quadrature $k = \sqrt{3}$ gives $B({}^4\mathrm{He}) \approx 25.1048\;\mathrm{MeV}$ ($-11.28\%$ relative to AME2020 $28.2957\;\mathrm{MeV}$ prior to $3$-cell volume terms).
