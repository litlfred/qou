*Let $R$ be a strictly linearly ordered commutative ring with formal Gaussian ring $R[i] = R \times R$, and let $D(z_{12}, z_{23})$ and $N(z_{12}, z_{23})$ be the denominator and adjugate-cleared skew-Cayley unitary of [the nearest-neighbor skew-Cayley theorem](#thm:nearest-neighbor-skew-cayley-su3). For $w_{12}, w_{23}, z_{12}, z_{23} \in R[i]$, set $D_A = D(w_{12}, w_{23})$, $D_B = D(z_{12}, z_{23})$, and $V = N(w_{12}, w_{23})^\dagger N(z_{12}, z_{23})$. For scalar amplitudes $a_1, a_2, b_1, b_2 \in R$ and a point $(c_1, s_1) \in R^2$ on the algebraic unit circle $c_1^2 + s_1^2 = 1$, define*
$$
  V_{\mathrm{gen}} \;=\; N\bigl((a_1 c_1, a_1 s_1), (b_1, 0)\bigr)^\dagger N\bigl((a_2, 0), (b_2, 0)\bigr), \qquad
  V_{\mathrm{orth}} \;=\; N\bigl((0, a_1), (b_1, 0)\bigr)^\dagger N\bigl((a_2, 0), (b_2, 0)\bigr),
$$
*let $V_{0,\mathrm{gen}}, V_{0,\mathrm{orth}}$ be their $b_1 = 0$ specialisations, and put*
$$
  \begin{aligned}
    A_{12} &= 2 a_2 (1 - a_1^2 + b_1^2), &
    B_{12} &= -2 a_1 (1 - a_2^2 - b_2^2 + 2 b_1 b_2), \\
    C_{13} &= 2 a_2 b_2 (1 - a_1^2 + b_1^2), &
    D_{13} &= 2 a_1 \bigl(-2 b_2 + b_1(1 + a_2^2 - b_2^2)\bigr).
  \end{aligned}
$$
*Assume $0 < a_1$, $a_1^2 < 1$, $0 < a_2$, $0 < b_2$, and $b_2^2 < 1 + a_2^2$. Then:*

1. **Exact two-sector $\mathrm{SU}(3)$ unitarity and real cube determinant.** *For all $w_{12}, w_{23}, z_{12}, z_{23} \in R[i]$,*
   $$
     V^\dagger V = (D_A^2 D_B^2)\,I_3 = V V^\dagger, \qquad
     \det V = (D_A^3 D_B^3, 0).
   $$
2. **Circle phase interference and orthogonal quadrature.** *Along $c_1^2 + s_1^2 = 1$,*
   $$
     |(V_{\mathrm{gen}})_{12}|^2 = A_{12}^2 + B_{12}^2 + 2 A_{12} B_{12} c_1, \qquad
     |(V_{\mathrm{gen}})_{13}|^2 = C_{13}^2 + D_{13}^2 + 2 C_{13} D_{13} c_1,
   $$
   *collapsing at the orthogonal point $(c_1, s_1) = (0, 1)$ to $|(V_{\mathrm{orth}})_{12}|^2 = A_{12}^2 + B_{12}^2$ and $|(V_{\mathrm{orth}})_{13}|^2 = C_{13}^2 + D_{13}^2$.*
3. **Subblock quartet equality, $s_1$-linearity, and strict maximization.** *With cleared four-entry rephasing quartets $J_{12}^{\mathrm{cl}}(M) = \operatorname{Im}(M_{11} M_{22} \bar M_{12} \bar M_{21})$ and $J_{23}^{\mathrm{cl}}(M) = \operatorname{Im}(M_{12} M_{23} \bar M_{13} \bar M_{22})$, one has $J_{12}^{\mathrm{cl}}(V) = J_{23}^{\mathrm{cl}}(V)$ identically, together with*
   $$
     \begin{aligned}
       \operatorname{Im}\bigl((V_{\mathrm{gen}})_{12}\,\overline{(V_{\mathrm{gen}})_{13}}\bigr)
         &= 4 s_1 a_1 a_2 (1 - a_1^2 + b_1^2)(b_2 - b_1)(1 + a_2^2 + b_2^2), \\
       J_{12}^{\mathrm{cl}}(V_{0,\mathrm{gen}})
         &= 8 s_1 a_1 a_2 b_2^2 (1 - a_1^2)(1 + a_1^2)^2 (1 + a_2^2 - b_2^2)(1 + a_2^2 + b_2^2),
     \end{aligned}
   $$
   *and the strict global maximum over $c_1^2 + s_1^2 = 1$ at $(c_1, s_1) = (0, 1)$:*
   $$
     0 < J_{12}^{\mathrm{cl}}(V_{0,\mathrm{orth}}), \qquad
     J_{12}^{\mathrm{cl}}(V_{0,\mathrm{gen}}) \le J_{12}^{\mathrm{cl}}(V_{0,\mathrm{orth}}), \qquad
     s_1 \ne 1 \implies J_{12}^{\mathrm{cl}}(V_{0,\mathrm{gen}}) < J_{12}^{\mathrm{cl}}(V_{0,\mathrm{orth}}).
   $$
