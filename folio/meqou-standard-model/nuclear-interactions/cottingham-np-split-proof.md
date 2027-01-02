*Item 1.* Expanding $Q_{\mathrm{iso}}^{\mathrm{cl}}(u_a, u_b, u_c) = u_a^2 + u_b^2 - 2u_c^2$ over all six permutations of $(u_1, u_2, u_3)$ places each $u_i^2$ four times with coefficient $+1$ (in the first two slots) and twice with coefficient $-2$ (in the third slot). Collecting like squares over $R$ yields $(4 - 4)(u_1^2 + u_2^2 + u_3^2) = 0$.

*Item 2.* Evaluating $Q_{\mathrm{iso}}^{\mathrm{cl}}$ on $(u_u, u_d) = (2, -1) \in R^2$ gives
$$
Q_{\mathrm{iso}}^{\mathrm{cl}}(-1, -1, 2) = 1 + 1 - 8 = -6, \qquad Q_{\mathrm{iso}}^{\mathrm{cl}}(2, 2, -1) = 4 + 4 - 2 = 6,
$$
$$
Q_{\mathrm{iso}}^{\mathrm{cl}}(-1, 2, -1) = 1 + 4 - 2 = 3, \qquad Q_{\mathrm{iso}}^{\mathrm{cl}}(2, -1, 2) = 4 + 1 - 8 = -3.
$$
Substituting these four evaluations into $C_{S=1}$ and $C_{S=0}$ gives $C_{S=1} = 2(-6 - 6) + (3 - (-3)) = -24 + 6 = -18$ and $C_{S=0} = 3(3 - (-3)) = 18$, whence $C_{S=1} - C_{S=0} = -36$ and $C_{S=1} + C_{S=0} = 0$. Moreover, whenever $(u_i - 2)(u_i + 1) = 0$ in $R$, $u_i^2 = u_i + 2$, so $Q_{\mathrm{iso}}^{\mathrm{cl}}(u_1, u_2, u_3) = (u_1 + 2) + (u_2 + 2) - 2(u_3 + 2) = (u_1 + u_2) - 2u_3$ coincides identically with the linear trace-free charge quadrupole.

*Item 3.* Expanding $(\tau + 1)(1 + t^2) - (\tau + (\tau + 1)t^2) = \tau + 1 + (\tau + 1)t^2 - \tau - (\tau + 1)t^2 = 1$ establishes the cleared angular partial-fraction identity. On the Pell hyperbola $s^2 - r^2 = 1$, factoring $(s + r)(s - r) = s^2 - r^2 = 1$ gives the first identity, and $1 - 2r(s - r) = (s^2 - r^2) - (2rs - 2r^2) + (1 - (s^2 - r^2)) = s^2 - 2rs + r^2 = (s - r)^2$ gives the second. For the electric numerator, polynomial division by $s^2 - r^2 - 1$ over $R$ gives
$$
2(s + r)^2(s^3 - r^3) - 3r(s + r)^2 - (2s + r) = (2s^3 + 4rs^2 + 4r^2 s + 2r^3 + 2s + r)(s^2 - r^2 - 1) = 0.
$$
Similarly, subtracting the cleared once-subtracted Born expression from the cleared causal Born expression leaves
$$
\bigl(3G_E^2(r^3 + 2r^2 s) + 3G_M^2 r(s^4 + 2rs^3 + 2r^2 s^2 + 2r^3 s + r^4)\bigr)(s^2 - r^2 - 1) + 3r^3(s + r)^2(G_E - G_M)^2 = 3r^3(s + r)^2(G_E - G_M)^2,
$$
with all $G_E G_M$ cross-terms coming exclusively from expanding $(G_E + r^2 G_M)^2$ in the subtraction piece to form $(G_E - G_M)^2$.

*Item 4.* Let $d := s - r > 0$. Substituting $s = d + r$ over $R$ factors both ultraviolet differences into homogeneous polynomials in $(d, r)$ with strictly positive integer coefficients:
$$
3s^2(s + r)^2 - 4r^3(2s + r) = d(3d^3 + 18d^2 r + 39dr^2 + 28r^3) > 0,
$$
$$
3s^2(s + r)^2 - 2r^2\bigl(2s^2 + (s + r)^2\bigr) = d(3d^3 + 18d^2 r + 33dr^2 + 20r^3) > 0.
$$
Likewise, $(\Lambda_D^2 + Q^2)^4 - Q^8 = \Lambda_D^8 + 4\Lambda_D^6 Q^2 + 6\Lambda_D^4 Q^4 + 4\Lambda_D^2 Q^6 > 0$ for $0 < Q$ and $0 < \Lambda_D$. Multiplying $4r^3(2s + r) < 3s^2(s + r)^2$ by $Q^8 > 0$ and applying $Q^8 < (\Lambda_D^2 + Q^2)^4$ multiplied by $3s^2(s + r)^2 > 0$ yields $4r^3(2s + r)Q^8 < 3s^2(s + r)^2(\Lambda_D^2 + Q^2)^4$ by transitivity.
