Let $R$ be a commutative ring. For any Weierstrass elliptic model $W = (a_1, a_2, a_3, a_4, a_6)$ over $R$, the Tate invariants $(c_4, c_6, \Delta)$ satisfy the universal syzygy $c_4^3 - c_6^2 = 1728\,\Delta$ \cite{tate1974}:

1. *Exact negative rational $j$-invariants of Klein's elliptic quotient and three further curves.* Over $R$, the conductor-$49$ elliptic factor $E_{\mathrm{Klein}} \colon y^2 + xy = x^3 - x^2 - 2x - 1$ of Klein's genus-$3$ quartic ($\mathrm{Jac}(\Sigma_3) \sim E_{\mathrm{Klein}}^3$) \cite{klein1879, elkies1999} and the elliptic curves $E_{50a}$ (conductor $50$), $E_{320}$ (conductor $320$) and $E_{50b}$ (conductor $50$, in the isogeny class $50b$, the quadratic twist of class $50a$ by $\mathbb{Q}(\sqrt{5})$) below \cite{cremona1997}, the first of which has the $j$-invariant $-\tfrac{25}{2}$ of the curve $E$ with $\mathrm{Jac}(\Sigma_4) \sim E^4$ over $\mathbb{C}$ for Bring's genus-$4$ curve \cite{riera-rodriguez-1992}, have strictly negative discriminants and negative rational $j$-invariants $j = c_4^3 / \Delta \in \mathbb{Q}_{< 0}$:

$$
  (c_4, \Delta, j)\bigl(E_{\mathrm{Klein}}\bigr) = (105, -343, -3375),
  \qquad
  (c_4, \Delta, j)\bigl(E_{50a}\bigr) = \bigl(25, -1250, -\tfrac{25}{2}\bigr),
$$

$$
  (c_4, \Delta, j)\bigl(E_{320}\bigr) = \bigl(16, -1600, -\tfrac{64}{25}\bigr),
  \qquad
  (c_4, \Delta, j)\bigl(E_{50b}\bigr) = \bigl(145, -800, -\tfrac{121945}{32}\bigr).
$$

2. *Ordered-ring disjointness from real split-nome Tate and colour spectral curves, and quadratic aether extension $k_{q(x)}$.* Let $R$ be a strict linearly ordered commutative ring. Every Weierstrass or real split-nome Tate curve $E_{q_T}$ ($0 < q_T < 1$) with $\Delta > 0$ satisfies $c_4^3 = 1728\Delta + c_6^2 \ge 1728\Delta > 0$, while the colour spectral quartic invariant $P_4(s)$ (with $q = s^2$) satisfies the sum-of-squares bound

$$
  32\,P_4(s) \;=\; (8s^2 + 2s - 5)^2 + 3(2s - 1)^2 + 36 \;\ge\; 36 \;>\; 0
$$

alongside positive degree-$12$ discriminant $N_{12}(s) > 0$, where

$$
  N_{12}(s) \;=\; 16s^{12} + 24s^{11} - 61s^{10} - 70s^9 + 135s^8 + 114s^7 - 164s^6 - 114s^5 + 135s^4 + 70s^3 - 61s^2 - 24s + 16 .
$$

Consequently, cross-cleared equality against any negative rational $j_\Sigma = N_\Sigma / D_\Sigma < 0$ ($N_\Sigma < 0 < D_\Sigma$) is impossible over $R$ for every local patch value $q(x) > 1$. Moreover, a constant rational invariant $j_\Sigma \in \mathbb{Q}$ can satisfy the cleared first-order Laurent modular equation on at most two values of $q$ (failing on at least one of any three distinct patches $q_1 < q_2 < q_3$), whereas for every patch $q(x) > 1$ with trace $\delta(x) := q(x) + q(x)^{-1}$, the quadratic :refterm[aether]{#aether} extension $k_{q(x)} := R[X]/(X^2 - \delta(x)X + 1)$ ([aether deformation parameter](#def:aether-parameter)) factors $(X - q(x))(X - q(x)^{-1}) = X^2 - \delta(x)X + 1$ with positive hyperbolic discriminant $\delta(x)^2 - 4 = (q(x) - q(x)^{-1})^2 > 0$.

3. *Rank-$3$ companion $q$-difference Cayley--Hamilton law, symmetric $(-r, 0, +r)$ Newton-polygon slope splitting, and unipotent Stokes dichotomy.* Over $R$, the companion endomorphism $C(a_2, a_1, a_0) \in \mathrm{End}_R(R^3)$ of the order-$3$ $q$-difference recurrence $\psi_{n+3} + a_2\psi_{n+2} + a_1\psi_{n+1} + a_0\psi_n = 0$ satisfies $\det(\lambda I_3 - C) = \lambda^3 + a_2\lambda^2 + a_1\lambda + a_0$ and $C^3 + a_2 C^2 + a_1 C + a_0 I_3 = 0$. For coefficient valuations $(v_0, v_1, v_2, v_3) \in \mathbb{Z}^4$ with consecutive Ramis--Sauloy--Zhang slopes $s_k := v_k - v_{k-1}$ ($k = 1, 2, 3$) \cite{ramis-sauloy-zhang2013}:
   - $s_1 + s_2 + s_3 = v_3 - v_0$, and the scalar cube $(\sigma_q - \alpha)^3$ has zero slope splitting ($s_1 = s_2 = s_3 = -v(\alpha)$);
   - every palindromic unimodular rank-$3$ companion system with valuations $(0, -r, -r, 0)$ ($r \ge 1$) splits into three distinct symmetric slopes

$$
  (s_1, s_2, s_3) \;=\; (-r,\; 0,\; +r),
  \qquad
  -r \;<\; 0 \;<\; +r,
  \qquad
  s_1 + s_2 + s_3 \;=\; 0,
$$

realized at $r = 1$ by the unknot colour-shift cubic $(X - 1)\bigl(X^2 - (q + q^{-1})X + 1\bigr)$, the recurrence $J_{k+2} - (q + q^{-1})J_{k+1} + J_k = 0$ of the unknot coloured Jones function $J_k = [k+1]$ with the constant solution adjoined \cite{garoufalidis-le-2005}, at $r = 2$ by the three-strand Borromean-step cubic $(X - 1)\bigl(X^2 - uX + 1\bigr)$ and at $r = 4$ by the figure-eight $g^2$ cubic $(X - 1)\bigl(X^2 - (u^2 - 2)X + 1\bigr)$, $u := 1 - q^2 - q^{-2}$, whose coefficients in the Laurent ring $R[q, q^{-1}]$ have lowest $q$-orders $(0, -1, -1, 0)$, $(0, -2, -2, 0)$ and $(0, -4, -4, 0)$ respectively; and over strict linearly ordered $R$ with $q > 1$, an upper-triangular unipotent Stokes operator $U(\alpha, \beta, \gamma)$ commutes with the graded diagonal model $\mathrm{diag}(q^{-r}, 1, q^r)$ if and only if $\alpha = \beta = \gamma = 0$.
