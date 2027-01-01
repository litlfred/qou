*Volume 1 core:* The ring-theoretic and geometric statement below is proved in full particle-free generality in [the two-sector cleared skew-Cayley quartet maximization theorem](#meqou-geometry-and-mass:thm:two-sector-skew-cayley-quartet-max); this block records its Standard Model specialisation.

Let $R$ be a strictly linearly ordered commutative ring, and let $R[i] := R \times R$ denote the formal Gaussian ring with multiplication $(a, b)(c, d) = (ac - bd,\, ad + bc)$, conjugation $\overline{(a, b)} = (a, -b)$, and squared modulus $|(a, b)|^2 = a^2 + b^2$. For any two nearest-neighbor skew-Hermitian $3 \times 3$ generation generators ($z_{13}^{(u)} = z_{13}^{(d)} = 0$) with amplitudes $w_{12}, w_{23}, z_{12}, z_{23} \in R[i]$, define the real sector denominators
$$
D_u := 1 + |w_{12}|^2 + |w_{23}|^2, \qquad
D_d := 1 + |z_{12}|^2 + |z_{23}|^2,
$$
the adjugate-cleared skew-Cayley numerators
$$
N(z_{12}, z_{23}) :=
\begin{pmatrix}
1 - |z_{12}|^2 + |z_{23}|^2 & 2 z_{12} & 2 z_{12} z_{23} \\
-2 \bar z_{12} & 1 - |z_{12}|^2 - |z_{23}|^2 & 2 z_{23} \\
2 \bar z_{12} \bar z_{23} & -2 \bar z_{23} & 1 + |z_{12}|^2 - |z_{23}|^2
\end{pmatrix},
$$
and the cleared two-sector Cabibbo--Kobayashi--Maskawa product $V := N(w_{12}, w_{23})^\dagger\, N(z_{12}, z_{23}) \in M_3(R[i])$ (representing $V_{\mathrm{CKM}} = U_u^\dagger U_d = (D_u D_d)^{-1} V$ whenever $D_u, D_d$ are invertible \cite{cabibbo1963,kobayashi-maskawa1973,wolfenstein1983}). Further, for scalar step magnitudes $a_u, a_d, c_u, c_d \in R$ and any point $(c_1, s_1) \in R^2$ on the algebraic unit circle $c_1^2 + s_1^2 = 1$, set
$$
V_{\mathrm{gen}} := N\bigl((a_u c_1, a_u s_1),\, (c_u, 0)\bigr)^\dagger N\bigl((a_d, 0),\, (c_d, 0)\bigr), \qquad
V_{\mathrm{orth}} := N\bigl((0, a_u),\, (c_u, 0)\bigr)^\dagger N\bigl((a_d, 0),\, (c_d, 0)\bigr),
$$
let $V_{0,\mathrm{gen}}, V_{0,\mathrm{orth}}$ denote their $c_u = 0$ specializations, and define the four real amplitudes
$$
\begin{aligned}
A_{12} &:= 2 a_d (1 - a_u^2 + c_u^2), &
B_{12} &:= -2 a_u (1 - a_d^2 - c_d^2 + 2 c_u c_d), \\
C_{13} &:= 2 a_d c_d (1 - a_u^2 + c_u^2), &
D_{13} &:= 2 a_u \bigl(-2 c_d + c_u (1 + a_d^2 - c_d^2)\bigr).
\end{aligned}
$$
Suppose $0 < a_u$, $a_u^2 < 1$, $0 < a_d$, $0 < c_d$, and $c_d^2 < 1 + a_d^2$. Then:

1. **Exact two-sector $\mathrm{SU}(3)$ unitarity and phase-universal real cube determinant:** For all $w_{12}, w_{23}, z_{12}, z_{23} \in R[i]$,
   $$
   V^\dagger V = (D_u^2 D_d^2)\, I_3, \qquad
   V V^\dagger = (D_u^2 D_d^2)\, I_3, \qquad
   \det V = (D_u^3 D_d^3,\, 0).
   $$
   In particular, $\operatorname{Im}(\det V) = 0$ identically for every relative complex phase between the up and down sectors, so the tree-level determinant phase vanishes ($\bar\theta_{\mathrm{tree}} = 0$) across the entire complex parameter space.

2. **Cleared $V_{us}$ and $V_{ub}$ phase-interference laws and orthogonal quadrature at $(c_1, s_1) = (0, 1)$:** Along the algebraic circle $c_1^2 + s_1^2 = 1$,
   $$
   |(V_{\mathrm{gen}})_{12}|^2 = A_{12}^2 + B_{12}^2 + 2 A_{12} B_{12} c_1, \qquad
   |(V_{\mathrm{gen}})_{13}|^2 = C_{13}^2 + D_{13}^2 + 2 C_{13} D_{13} c_1,
   $$
   which collapse at the canonical $J^2 = -I$ orthogonal complex structure $(c_1, s_1) = (0, 1)$ ($\varphi_1 = \pi / 2$) to pure quadrature \cite{fritzsch-xing1995,fritzsch-xing2000}:
   $$
   |(V_{\mathrm{orth}})_{12}|^2 = A_{12}^2 + B_{12}^2, \qquad
   |(V_{\mathrm{orth}})_{13}|^2 = C_{13}^2 + D_{13}^2.
   $$

3. **Subblock Jarlskog plaquette equality, $\sin\varphi_1$ linearity, and strict maximization at $(c_1, s_1) = (0, 1)$:** Defining the cleared four-entry Jarlskog plaquettes $J_{12}^{\mathrm{cl}}(M) := \operatorname{Im}(M_{11} M_{22} \bar M_{12} \bar M_{21})$ and $J_{23}^{\mathrm{cl}}(M) := \operatorname{Im}(M_{12} M_{23} \bar M_{13} \bar M_{22})$, one has $J_{12}^{\mathrm{cl}}(V) = J_{23}^{\mathrm{cl}}(V)$ identically for all $w_{12}, w_{23}, z_{12}, z_{23} \in R[i]$, together with the exact linear-in-$s_1$ factorizations
   $$
   \begin{aligned}
   \operatorname{Im}\bigl((V_{\mathrm{gen}})_{12}\,\overline{(V_{\mathrm{gen}})_{13}}\bigr)
     &= 4 s_1 a_u a_d (1 - a_u^2 + c_u^2)(c_d - c_u)(1 + a_d^2 + c_d^2), \\
   J_{12}^{\mathrm{cl}}(V_{0,\mathrm{gen}})
     &= 8 s_1 a_u a_d c_d^2 (1 - a_u^2)(1 + a_u^2)^2 (1 + a_d^2 - c_d^2)(1 + a_d^2 + c_d^2),
   \end{aligned}
   $$
   and the strict global maximum over $c_1^2 + s_1^2 = 1$ at $(c_1, s_1) = (0, 1)$:
   $$
   0 < J_{12}^{\mathrm{cl}}(V_{0,\mathrm{orth}}), \qquad
   J_{12}^{\mathrm{cl}}(V_{0,\mathrm{gen}}) \le J_{12}^{\mathrm{cl}}(V_{0,\mathrm{orth}}), \qquad
   s_1 \ne 1 \implies J_{12}^{\mathrm{cl}}(V_{0,\mathrm{gen}}) < J_{12}^{\mathrm{cl}}(V_{0,\mathrm{orth}}).
   $$
