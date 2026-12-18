Let $R$ be a commutative ring and let $K$ be a strict ordered field.

1. **Dineutron ($A = 2$, $S = 0$ reciprocal port) and FCC Gershgorin positivity.** For every $q \in K$ with $q > 0$ and $q \neq 1$, $(q - 1)^2 > 0$ implies $q + q^{-1} > 2$, so the singlet susceptibility $\chi_{nn}(q) := \frac{2}{q + q^{-1}}$ satisfies $0 < \chi_{nn}(q) < 1$ and $\delta\chi_{nn}(q) := \chi_{nn}(q) - 1 = -\frac{(q - 1)^2}{q^2 + 1} < 0$, with $2 \times 2$ port determinant $\det \mathcal{L}_{2n} = 1 + 2\delta\chi_{nn}(q) < 1$. Whenever moreover $q + q^{-1} < \frac{48}{23}$ (a neighbourhood of $q = 1$), $\chi_{nn}(q) > \frac{23}{24}$, so $-\frac{1}{24} < \delta\chi_{nn}(q) < 0$, and every lattice vertex of coordination degree $d \le 12$ satisfies strict Gershgorin diagonal dominance $(1 + d\,\delta\chi_{nn}(q)) - d\,(-\delta\chi_{nn}(q)) = 1 + 2 d\,\delta\chi_{nn}(q) > 0$.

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

The evaluation at the input $q_0$, the light-binding signs conditional on [the port-reduction conjecture](#conj:kirchhoff-tellegen-port-reduction-hypothesis) and the comparison with experiment are in [Conditional light-binding signs](#rem:kirchhoff-tellegen-light-binding-signs).
